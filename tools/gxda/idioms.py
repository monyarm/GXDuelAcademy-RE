"""Rewrite a decompiler's draft of a card-effect function in the project's own terms.

asmlift, m2c and Ghidra spell a bitfield read as the shifts and masks the compiler made of it, and an
array element as address arithmetic; old_agbcc makes other instructions of those than of the field
access.  Every expression is parsed and evaluated to "bits POS..POS+WIDTH of the object at BASE", and
printed as the struct field that lies there (src/include/structs/*.h):

    (u32)(*a0 << 31) >> 31                                   args->player
    (63 & p0[v0].field_28) << 1 | p0[v0].field_27 >> 7       Duelist[v0].hand_count
    ((t & 127) * 80 + ((128 & t) << 16 >> 23) * 11016 + (u32)&Duelist)[18] ...   LOCATION_CARD(t).card

The result only has to be plausible C: lift.py keeps it when it scores better than the draft."""

import functools
import re

from gxda import structs
from gxda.levers import _blank, _block_end, _skip_parens

SIZES = {'u8': 1, 's8': 1, 'char': 1, 'vu8': 1, 'u16': 2, 's16': 2, 'short': 2, 'vu16': 2, 'u32': 4, 's32': 4,
         'int': 4, 'vu32': 4, 'long': 4, 'unsigned': 4, 'signed': 4, 'void': 1, 'bool8': 1}
TOKEN = re.compile(r'\s*(0[xX][0-9A-Fa-f]+[uUlL]*|\d+[uUlL]*|[A-Za-z_]\w*|"(?:\\.|[^"\\])*"|->|\+\+|--|<<=|>>=|<<|>>|'
                   r'[<>=!+\-*/%&|^]=|&&|\|\||[-+*/%&|^~!<>=?:,.()\[\]])')
BINARY = {'*': 13, '/': 13, '%': 13, '+': 12, '-': 12, '<<': 11, '>>': 11, '<': 10, '>': 10, '<=': 10, '>=': 10,
          '==': 9, '!=': 9, '&': 8, '^': 7, '|': 6, '&&': 5, '||': 4}
ASSIGN = {'=', '+=', '-=', '*=', '/=', '%=', '&=', '|=', '^=', '<<=', '>>='}
FLIP = {'<': '>', '>': '<', '<=': '>=', '>=': '<=', '==': '==', '!=': '!='}
PLAYER_STRIDE, CARD_STRIDE, CARDS_AT = 0x2B08, 0x50, 0x24
SELECT_AT = 2 * PLAYER_STRIDE
LOCATIONS = {'location', 'target', 'link_target', 'zone'}    # 8-bit fields holding player << 7 | slot
TABLES = {'card_number_to_id': 2, 'card_stats': 4}


class ParseError(ValueError):
    pass


# ---------------------------------------------------------------- expressions -> tuples

class Parser:
    def __init__(self, text: str, types: set):
        self.toks, at = [], 0
        text = text.rstrip()
        while at < len(text):
            m = TOKEN.match(text, at)
            if not m:
                raise ParseError(text[at:at + 20])
            self.toks.append(m.group(1))
            at = m.end()
        self.i, self.types = 0, types

    def peek(self, k: int = 0):
        return self.toks[self.i + k] if self.i + k < len(self.toks) else None

    def next(self, want: str = None):
        t = self.peek()
        if t is None or want and t != want:
            raise ParseError(f'expected {want}, got {t}')
        self.i += 1
        return t

    def all(self):
        e = self.comma()
        if self.peek() is not None:
            raise ParseError(self.peek())
        return e

    def comma(self):
        e = self.assign()
        while self.peek() == ',':
            self.next()
            e = ('bin', ',', e, self.assign())
        return e

    def assign(self):
        left = self.ternary()
        if self.peek() in ASSIGN:
            return ('asg', self.next(), left, self.assign())
        return left

    def ternary(self):
        c = self.binary(4)
        if self.peek() != '?':
            return c
        self.next()
        a = self.assign()
        self.next(':')
        return ('tern', c, a, self.assign())

    def binary(self, least: int):
        left = self.unary()
        while BINARY.get(self.peek(), 0) >= least:
            op = self.next()
            left = ('bin', op, left, self.binary(BINARY[op] + 1))
        return left

    def type_name(self):
        """The type in parentheses at the cursor, or None."""
        k, words = 1, []
        while self.peek(k) and re.match(r'[A-Za-z_]\w*$', self.peek(k)):
            words.append(self.peek(k))
            k += 1
        stars = 0
        while self.peek(k) == '*':
            stars, k = stars + 1, k + 1
        if not words or self.peek(k) != ')' or not (words[0] == 'struct' or all(
                w in self.types or w in ('const', 'volatile') for w in words)):
            return None
        self.i += k + 1
        return ' '.join(words) + (' ' + '*' * stars if stars else '')

    def unary(self):
        t = self.peek()
        if t in ('-', '~', '!', '*', '&', '+'):
            self.next()
            return ('un', t, self.unary())
        if t in ('++', '--'):
            self.next()
            return ('un', t, self.unary())
        if t == '(':
            name = self.type_name()
            if name:
                return ('cast', name, self.unary())
        return self.postfix()

    def postfix(self):
        t = self.next()
        if t == '(':
            e = self.comma()
            self.next(')')
        elif re.match(r'\d', t):
            e = ('num', int(re.sub(r'[uUlL]+$', '', t), 0), t)
        elif re.match(r'[A-Za-z_"]', t):
            e = ('id', t)
        else:
            raise ParseError(t)
        while True:
            t = self.peek()
            if t == '(':
                self.next()
                args = []
                while self.peek() != ')':
                    args.append(self.assign())
                    if self.peek() == ',':
                        self.next()
                self.next(')')
                e = ('call', e, tuple(args))
            elif t == '[':
                self.next()
                e = ('idx', e, self.comma())
                self.next(']')
            elif t in ('.', '->'):
                self.next()
                e = ('mem', e, self.next(), t == '->')
            elif t in ('++', '--'):
                self.next()
                e = ('post', t, e)
            else:
                return e


def show(e, prec: int = 0) -> str:
    kind = e[0]
    if kind == 'num':
        return e[2]
    if kind == 'id':
        return e[1]
    if kind == 'call':
        return f"{show(e[1], 15)}({', '.join(show(a, 2) for a in e[2])})"
    if kind == 'idx':
        return f'{show(e[1], 15)}[{show(e[2])}]'
    if kind == 'mem':
        return f"{show(e[1], 15)}{'->' if e[3] else '.'}{e[2]}"
    if kind == 'post':
        return show(e[2], 15) + e[1]
    if kind == 'un':
        s, p = e[1] + show(e[2], 14), 14
    elif kind == 'cast':
        s, p = f'({e[1]}){show(e[2], 14)}', 14
    elif kind == 'bin':
        p = BINARY.get(e[1], 1)
        s = show(e[2], p) + (', ' if e[1] == ',' else f' {e[1]} ') + show(e[3], p + 1)
    elif kind == 'asg':
        s, p = f'{show(e[2], 14)} {e[1]} {show(e[3], 2)}', 2
    else:
        s, p = f'{show(e[1], 4)} ? {show(e[2], 2)} : {show(e[3], 2)}', 3
    return f'({s})' if p < prec else s


FOLD = {'+': lambda a, b: a + b, '-': lambda a, b: a - b, '<<': lambda a, b: a << b, '*': lambda a, b: a * b}


def fold(e):
    """E with sums, products and shifts of two numbers (how a constant load was split up) computed."""
    if not isinstance(e, tuple) or not e or e[0] in ('num', 'id'):
        return e
    e = tuple(fold(x) for x in e)
    if e[0] == 'bin' and e[1] in FOLD and e[2][0] == e[3][0] == 'num' and FOLD[e[1]](e[2][1], e[3][1]) >= 0:
        return num(FOLD[e[1]](e[2][1], e[3][1]))
    return e


def num(v: int):
    return ('num', v, str(v))


# ---------------------------------------------------------------- struct fields by bit position

@functools.lru_cache(maxsize=None)
def fields(name: str) -> dict:
    """{(bit, width): (member, elements)} of a struct; an array's width is one element's."""
    out, layout = {}, structs.layout()[name]
    offs = dict((m, o) for o, m in layout['fields'])
    for unit, bits in structs.bitfields().get(name, {}).items():
        for _, shift, mask, full in bits:
            out[unit * 8 + shift, bin(mask).count('1')] = (full[len(name) + 1:], 0)
    text = re.sub(r'/\*.*?\*/', '', _header(name), flags=re.S)
    for typ, member, dims in re.findall(r'\b(\w+)\s+(\w+)\s*((?:\[[^\]]*\]\s*)*)(?=;)', text):
        if typ in SIZES and member in offs:
            n = re.fullmatch(r'\[\s*(\w+)\s*\]\s*', dims)
            many = int(n.group(1), 0) if n and re.fullmatch(r'\d+|0x[0-9A-Fa-f]+', n.group(1)) else 1 if dims else 0
            out.setdefault((offs[member] * 8, SIZES[typ] * 8), (member, many))
    # fields that cross their storage unit have no mask equate; they follow the field before them
    prev = None
    for member, width in re.findall(r'\bu(?:8|16|32)\s+(\w+)\s*:\s*(\d+)', text):
        at = next((b for (b, w), (m, _) in out.items() if m == member and w == int(width)), None)
        if at is None and prev is not None:
            at = prev
            out[at, int(width)] = (member, 0)
        prev = at + int(width) if at is not None else None
    return out


@functools.lru_cache(maxsize=None)
def members(name: str) -> dict:
    """{member: (offset, type)} of a project struct's plain (not bitfield) members."""
    offs = {m: o for o, m in structs.layout().get(name, {'fields': []})['fields']}
    text = re.sub(r'/\*.*?\*/', '', _header(name), flags=re.S)
    return {m: (offs[m], t + re.sub(r'\s', '', d)) for t, m, d in
            re.findall(r'\b((?:struct\s+)?\w+)\s+(\w+)\s*((?:\[[^\]]*\]\s*)*)(?=;)', text) if m in offs}


@functools.lru_cache(maxsize=None)
def _header(name: str) -> str:
    import os
    from gxda import paths
    path = os.path.join(paths.INCLUDE_DIR, 'structs', name + '.h')
    if not os.path.exists(path):
        return ''
    m = re.search(rf'^struct {name}\s*\{{(.*?)^\}}', open(path).read(), re.S | re.M)
    return m.group(1) if m else ''


class Bits:
    """WIDTH bits at bit POS of BASE, shifted left by K; BASE is ('args',), ('val', expr),
    ('field', text) or ('mem', linear address)."""

    def __init__(self, base, pos, width, k=0):
        self.base, self.pos, self.width, self.k = base, pos, width, k

    def at(self, pos, width, k):
        return Bits(self.base, pos, width, k) if width > 0 else None


class Lin:
    """A sum: {expression: coefficient} + const."""

    def __init__(self, terms=None, const=0):
        self.terms, self.const = {k: v for k, v in (terms or {}).items() if v}, const

    def __add__(self, o):
        t = dict(self.terms)
        for k, v in o.terms.items():
            t[k] = t.get(k, 0) + v
        return Lin(t, self.const + o.const)

    def times(self, n):
        return Lin({k: v * n for k, v in self.terms.items()}, self.const * n)


def memo(f):
    """Remember F's result per expression: the forms are tried at every level of a nest."""
    @functools.wraps(f)
    def g(self, e):
        key = f.__name__, e
        if key not in self.seen:
            self.seen[key] = f(self, e)
        return self.seen[key]
    return g


class Rewriter:
    def __init__(self, types: dict, local: dict, args: str | None):
        self.types, self.local, self.args = types, local, args     # name -> type; struct -> (size, {member: ...})
        self.used, self.seen = set(), {}

    # -- types
    @memo
    def typ(self, e):
        k = e[0]
        if k == 'cast':
            return e[1]
        if k == 'id':
            return self.types.get(e[1])
        if k == 'un' and e[1] == '&':
            t = self.typ(e[2])
            return t + ' *' if t and '[' not in t else t and t.split('[')[0] + ' *'
        if k == 'un' and e[1] == '*' or k == 'idx':
            return self.elem(self.typ(e[2] if k == 'un' else e[1]))
        if k == 'mem':
            m = self.member(e)
            return m[1] if m else None
        if k == 'bin' and e[1] in '+-':
            t = self.typ(e[2])
            return t if t and (t.endswith('*') or '[' in t) else self.typ(e[3])
        return None

    @staticmethod
    def elem(t):
        if not t:
            return None
        if '[' in t:
            return re.sub(r'\s*\[[^\]]*\]', '', t, count=1)
        return t[:-1].strip() if t.endswith('*') else None

    def size(self, t):
        if not t or t.endswith('*'):
            return 4 if t else None
        if '[' in t:
            n = int(re.search(r'\[\s*(\w+)\s*\]', t).group(1), 0)
            inner = self.size(self.elem(t))
            return inner and n * inner
        t = re.sub(r'\b(const|volatile)\b', '', t).strip()
        if t.startswith('struct '):
            name = t[7:]
            return self.local[name][0] if name in self.local else structs.layout().get(name, {}).get('size')
        return SIZES.get(t.split()[-1])

    def member(self, e):
        """(offset, type) of a member of a struct the draft defines."""
        t = self.typ(e[1])
        t = self.elem(t) if e[3] else t
        if not t or not t.startswith('struct '):
            return None
        s = self.local.get(t[7:])
        return s[1].get(e[2]) if s else members(t[7:]).get(e[2])

    # -- addresses
    @memo
    def lvalue(self, e):
        """The address of an lvalue as a Lin, or None."""
        if e[0] == 'un' and e[1] == '*':
            return self.linear(e[2])
        if e[0] == 'idx':
            base, size = self.linear(e[1]), self.size(self.typ(e))
            return base + self.linear(e[2]).times(size) if base and size else None
        if e[0] == 'mem':
            m = self.member(e)
            base = self.linear(e[1]) if e[3] else self.lvalue(e[1])
            return base + Lin(const=m[0]) if m and base else None
        if e[0] == 'id' and e[1] == 'Duelist':
            return Lin({e: 1})
        return None

    @memo
    def linear(self, e):
        k = e[0]
        if k == 'num':
            return Lin(const=e[1])
        if k == 'cast' and (e[1].endswith('*') or self.size(e[1]) == 4):
            return self.linear(e[2])
        if k == 'un' and e[1] == '&':
            a = self.lvalue(e[2])
            return a if a else Lin({e[2]: 1}) if e[2][0] == 'id' else Lin({self.go(e): 1})
        if k == 'mem' and (m := self.member(e)) and '[' in m[1]:
            return self.lvalue(e)
        if k == 'bin' and e[1] in ('+', '-'):
            sides = []
            for x, other in ((e[2], e[3]), (e[3], e[2])):
                t = self.typ(other)
                n = self.size(self.elem(t)) if t and (t.endswith('*') or '[' in t) else 1
                if other == ('id', 'Duelist') and '11016' in show(x) + str(int(PLAYER_STRIDE) * ('0x2B08' in show(x))):
                    n = 1    # m2c: the stride is multiplied out already
                sides.append(self.linear(x).times(n or 1))
            return sides[0] + sides[1].times(1 if e[1] == '+' else -1)
        if k == 'bin' and e[1] == '*':
            for a, b in ((e[2], e[3]), (e[3], e[2])):
                v = self.linear(a)
                if not v.terms:
                    return self.linear(b).times(v.const)
        b = self.bits(e)
        if b:
            try:
                return Lin({self.emit(b.at(b.pos, b.width, 0)): 1 << b.k})
            except ParseError:
                return Lin({e: 1})
        if k == 'bin' and e[1] == '<<' and e[3][0] == 'num':
            return self.linear(e[2]).times(1 << e[3][1])
        return Lin({self.go(e): 1})

    # -- bits
    @memo
    def bits(self, e):
        k = e[0]
        if k == 'id' and self.types.get(e[1]) in ('u16', 'u8'):
            return Bits(('val', e), 0, 8 * SIZES[self.types[e[1]]])
        if k in ('idx', 'mem') or k == 'un' and e[1] == '*':
            t = self.typ(e)
            size = self.size(t)
            addr = self.lvalue(e) if t and size and size <= 4 and '[' not in t and not t.endswith('*') else None
            return self.object(addr, size * 8) if addr else None
        if k == 'cast':
            b, n = self.bits(e[2]), self.size(e[1])
            if not b or not n or e[1].endswith('*'):
                return None
            keep = min(b.width, 8 * n - b.k)
            return b.at(b.pos, keep, b.k)
        if k != 'bin':
            return None
        op = e[1]
        if op == '*' and e[3][0] == 'num' and e[3][1] and not e[3][1] & e[3][1] - 1:
            op, e = '<<', ('bin', '<<', e[2], num(e[3][1].bit_length() - 1))
        if op in ('<<', '>>') and e[3][0] == 'num':
            b, n = self.bits(e[2]), e[3][1]
            if not b:
                return None
            if op == '<<':
                return b.at(b.pos, min(b.width, 32 - b.k - n), b.k + n)
            if n <= b.k:
                return b.at(b.pos, b.width, b.k - n)
            return b.at(b.pos + n - b.k, b.width - n + b.k, 0)
        if op == '&':
            for x, m in ((e[2], e[3]), (e[3], e[2])):
                mask = self.constant(m)
                b = self.bits(x) if mask is not None else None
                if b:
                    want = mask & ((1 << b.width) - 1) << b.k
                    if not want:
                        return None
                    lo = (want & -want).bit_length() - 1
                    if want >> lo & (want >> lo) + 1:
                        return None
                    return b.at(b.pos + lo - b.k, (want >> lo).bit_length(), lo)
        if op == '|':
            a, b = self.bits(e[2]), self.bits(e[3])
            if a and b and a.base == b.base:
                a, b = sorted((a, b), key=lambda x: x.k)
                if a.k + a.width == b.k and a.pos + a.width == b.pos:
                    return a.at(a.pos, a.width + b.width, a.k)
        return None

    @memo
    def constant(self, e):
        v = self.linear(e) if e[0] in ('num', 'bin', 'un') and not re.search(r'[A-Za-z_]\w*\s*[\[(]', show(e)) else None
        if e[0] == 'un' and e[1] == '-' and e[2][0] == 'num':
            return -e[2][1] & 0xFFFFFFFF
        return v.const if v and not v.terms and e[0] != 'un' else None

    def object(self, addr, width):
        """The Bits of a WIDTH-bit load at ADDR: a base object and the bit position in it."""
        terms, const = dict(addr.terms), addr.const
        base = next((t for t in terms if t[0] == 'id' and terms[t] == 1 and
                     (t[1] in ('Duelist', self.args) or t[1] in structs.layout() and t[1] in self.types)), None)
        if base is None:
            return None
        del terms[base]
        if base[1] == self.args:
            return Bits(('args',), const * 8, width) if not terms else None
        if base[1] != 'Duelist':
            return Bits(('global', base[1]), const * 8, width) if not terms else None
        # `1 - player` as an index arrives as -1 * stride + stride
        for t, c in list(terms.items()):
            if c in (-PLAYER_STRIDE, -11):
                del terms[t]
                terms['call', ('id', 'OPPONENT'), (t,)] = -c
                const += c
        if const >= SELECT_AT:
            index = sorted(terms.items(), key=lambda kv: -kv[1])
            if not index:
                return Bits(('select',), (const - SELECT_AT) * 8, width)
            if [c for _, c in index] == [11, 1] and const < SELECT_AT + 22 and width == 8:
                at = const - SELECT_AT
                return Bits(('val', ('idx', ('idx', ('id', 'DUEL_FIELD->select.unk_0'), self.plus(index[0][0], at // 11)),
                                     self.plus(index[1][0], at % 11))), 0, 8)
            return None
        player = [t for t, c in terms.items() if c == PLAYER_STRIDE]
        for t in player:
            del terms[t]
        who = player[0] if player else num(const // PLAYER_STRIDE)
        const %= PLAYER_STRIDE
        if len(player) > 1:
            return None
        slot = [t for t, c in terms.items() if c == CARD_STRIDE]
        inner = structs.layout()['Duelist']
        hand = next(o for o, m in inner['fields'] if m == 'hand')
        if CARDS_AT <= const < hand:
            for t in slot:
                del terms[t]
            if len(slot) > 1 or terms:
                return None
            n, off = divmod(const - CARDS_AT, CARD_STRIDE)
            return Bits(('card', who, self.plus(slot[0], n) if slot else num(n)), off * 8, width)
        if not terms:
            return Bits(('duelist', who), const * 8, width)
        (t, c), = terms.items() if len(terms) == 1 else ((None, 0),)
        for (bit, w), (name, many) in fields('Duelist').items():
            if many and c == w // 8 and w == width and bit // 8 <= const < bit // 8 + 0x80:
                self.used.add('Duelist')
                return Bits(('val', ('idx', ('id', f'Duelist[{show(who)}].{name}'), self.plus(t, const - bit // 8))), 0, w)
        return None

    @staticmethod
    def plus(e, n):
        return ('bin', '+', e, num(n)) if n else e

    def emit(self, b):
        """The expression for B, its shift included; ParseError when no field lies there."""
        kind = b.base[0]
        if kind == 'val':
            name, table, whole = b.base[1], None, {'u16': 16, 'u8': 8}.get(self.types.get(show(b.base[1])), 8)
            e = self.part(name, b.pos, b.width, whole, True)
        else:
            struct, text = {
                'args': ('CardEffectArgs', 'args->'), 'select': ('TargetSelect', 'DUEL_FIELD->select.'),
                'global': (b.base[-1], f'{b.base[-1]}.'),
                'duelist': ('Duelist', f'Duelist[{show(b.base[1])}].' if kind == 'duelist' else ''),
                'card': ('DuelCard', self.card(b.base) + '.' if kind == 'card' else '')}[kind]
            self.used.add(struct)
            table, e = fields(struct), None
            for (bit, width), (name, many) in table.items():
                if many and width == b.width and 0 <= (n := b.pos - bit) < width * many and not n % width:
                    e = ('idx', ('id', text + name), num(n // width))
                    break
                if not many and bit <= b.pos and b.pos + b.width <= bit + width and (
                        (b.pos, b.width) == (bit, width) or name in LOCATIONS or name in ('unk_4', 'unk_6')):
                    e = self.part(('id', text + name), b.pos - bit, b.width, width, name in LOCATIONS or width == 16)
                    if e:
                        break
        if e is None:
            raise ParseError(f'no field at bit {b.pos} width {b.width} of {b.base}')
        return ('bin', '<<', e, num(b.k)) if b.k else e

    def part(self, e, pos, width, whole, location):
        if (pos, width) == (0, whole):
            return e
        if location and (pos, width) == (0, 7):
            return ('call', ('id', 'LOCATION_SLOT'), (e,))
        if location and (pos, width) == (7, 1):
            return ('call', ('id', 'LOCATION_PLAYER'), (e,))
        return ('bin', '&', ('bin', '>>', e, num(pos)) if pos else e, num((1 << width) - 1))

    def card(self, base):
        _, who, slot = base
        if who[0] == slot[0] == 'call' and who[1] == ('id', 'LOCATION_PLAYER') and slot[1] == ('id', 'LOCATION_SLOT') \
                and who[2] == slot[2]:
            return f'LOCATION_CARD({show(who[2][0])})'
        return f'Duelist[{show(who)}].cards[{show(slot)}]'

    # -- the rewrite
    @memo
    def go(self, e):
        """E with every sub-expression that is a field spelled as that field."""
        try:
            b = self.bits(e)
            if b:
                out = self.emit(b)
                if e[0] == 'bin' and e[1] == '&' and b.k:
                    for x, m in ((e[2], e[3]), (e[3], e[2])):
                        if m[0] == 'num' and (s := self.bits(x)) and (s.k, s.width) == (b.k, b.width):
                            out = ('bin', '&', out, m)
                if e[0] != 'id':
                    return out
        except ParseError:
            pass
        k = e[0]
        if k == 'bin' and e[1] in ('&&', '||') or k == 'un' and e[1] == '!':
            return self.truth(e)
        if k == 'bin' and e[1] in FLIP:
            c = self.compare(e)
            if c:
                return c
        if k == 'bin' and e[1] == '&':
            c = self.compare(('bin', '!=', e, num(0)))
            if c and c[0] == 'bin' and c[1] == '&&':
                return c
        if k == 'bin' and e[1] == '-' and e[2] == ('num', 1, e[2][-1]) and (b := self.bits(e[3])) and b.width == 1:
            return ('call', ('id', 'OPPONENT'), (self.go(e[3]),))
        if k in ('idx', 'un') and (k == 'idx' or e[1] == '*'):
            a = self.lvalue(e) if self.typ(e) else None
            for name, size in TABLES.items():
                if a and ('id', name) in a.terms and self.size(self.typ(e)) == size:
                    rest = [(t, c) for t, c in a.terms.items() if t != ('id', name)]
                    if len(rest) == 1 and rest[0][1] == size and not a.const:
                        return ('idx', ('id', name), rest[0][0])
        if k == 'call':
            return ('call', e[1], tuple(self.go(a) for a in e[2]))
        return tuple(self.go(x) if isinstance(x, tuple) and x and isinstance(x[0], str) and i else x
                     for i, x in enumerate(e))

    def truth(self, e):
        """E as a condition: a field tested for being set does not need its place in the word."""
        if e[0] == 'bin' and e[1] in ('&&', '||'):
            return ('bin', e[1], self.truth(e[2]), self.truth(e[3]))
        if e[0] == 'un' and e[1] == '!':
            return ('un', '!', self.truth(e[2]))
        b = self.bits(e)
        try:
            return self.emit(b.at(b.pos, b.width, 0)) if b else self.go(e)
        except ParseError:
            return self.go(e)

    def compare(self, e):
        op, x, y = e[1:]
        c = self.constant(y)
        if c is None:
            c, x, op = self.constant(x), y, FLIP[op]
        if c is None:
            return None
        # sign tests of a field shifted to the top
        inner = x[2] if x[0] == 'cast' and self.size(x[1]) == 4 else x
        b = self.bits(inner)
        try:
            if b and c == 0 and op in ('<', '>=') and b.k + b.width == 32 and b.k:
                top = self.emit(b.at(b.pos + b.width - 1, 1, 0))
                return ('bin', '!=', top, num(0)) if op == '<' else ('un', '!', top)
            if b and op in ('==', '!='):
                if c & ((1 << b.k) - 1):
                    return None
                field = self.emit(b.at(b.pos, b.width, 0))
                if b.width == 1 and op == '==' and not c:
                    return ('un', '!', field)
                return ('bin', op, field, num(c >> b.k))
        except ParseError:
            pass
        # several adjacent fields tested by one masked compare
        if op in ('==', '!=') and x[0] == 'bin' and x[1] == '&' and b:
            struct = {'args': 'CardEffectArgs', 'card': 'DuelCard', 'duelist': 'Duelist'}.get(b.base[0])
            parts, pos = [], b.pos
            for (bit, width), (_, many) in sorted(fields(struct).items()) if struct else ():
                if bit == pos and not many and bit + width <= b.pos + b.width:
                    value = c >> b.k >> (bit - b.pos) & (1 << width) - 1
                    parts.append(('bin', op, self.emit(b.at(bit, width, 0)), num(value)))
                    pos += width
            if parts and pos == b.pos + b.width:
                return functools.reduce(lambda p, q: ('bin', '&&' if op == '==' else '||', p, q), parts)
        # (u16)(slot - 100) <= 26
        while x[0] == 'cast' and self.size(x[1]) == 4 and x[2][0] == 'cast':
            x = x[2]
        if op in ('<=', '>') and c == 26 and x[0] == 'cast':
            v = self.linear(x[2])
            if v.const == -100 and len(v.terms) == 1 and next(iter(v.terms.values())) == 1:
                t = ('call', ('id', 'IS_TOKEN_SLOT'), (next(iter(v.terms)),))
                return t if op == '<=' else ('un', '!', t)
        return None


# ---------------------------------------------------------------- the draft's text

NAME = r'[A-Za-z_]\w*'
DECL = re.compile(rf'^[ \t]*(?:register\s+)?((?:const\s+)?(?:struct\s+)?{NAME}(?:\s*\*+)?)\s*\b({NAME})\s*((?:\[\w+\])*)\s*'
                  r'(?:=\s*([^;]+))?;[ \t]*$', re.M)


def _local_structs(text: str) -> dict:
    """{name: (size, {member: (offset, type)})} of the structs a draft defines."""
    out = {}

    def body(src: str, union: bool):
        at, size, align, members = 0, 0, 1, {}
        pos = 0
        while pos < len(src):
            m = re.compile(r'\s*(union|struct)\s*\{').match(src, pos)
            if m:
                end = _block_end(src, m.end() - 1)
                n, a, inner = body(src[m.end():end], m.group(1) == 'union')
                m2 = re.compile(rf'\s*({NAME})?\s*;').match(src, end + 1)
                if not m2:
                    raise ParseError('nested struct')
                base = 0 if union else -(-at // a) * a
                if m2.group(1):
                    key = f'{m2.group(1)}@{len(out)}'
                    out[key] = (n, inner)
                    members[m2.group(1)] = (base, 'struct ' + key)
                pos = m2.end()
            else:
                m = re.compile(rf'\s*((?:struct\s+)?{NAME}\s*\**)\s*({NAME})\s*((?:\[\w+\])*)\s*;').match(src, pos)
                if not m:
                    if src[pos:].strip():
                        raise ParseError(src[pos:pos + 30])
                    break
                t, dims = m.group(1).strip(), [int(d, 0) for d in re.findall(r'\[(\w+)\]', m.group(3))]
                a = 4 if t.endswith('*') else SIZES.get(t) or 4
                n = a if t.endswith('*') or t in SIZES else out.get(t[7:], (4,))[0]
                for d in dims:
                    n *= d
                base = 0 if union else -(-at // a) * a
                members[m.group(2)] = (base, t + m.group(3))
                pos = m.end()
            align = max(align, a)
            at = base + n
            size = max(size, at)
        return -(-size // align) * align, align, members

    for m in re.finditer(rf'\bstruct\s+({NAME})\s*\{{', text):
        end = _block_end(text, m.end() - 1)
        n, _, members = body(text[m.end():end], False)
        out[m.group(1)] = (n, members)
    return out


def _inline(head_types: dict, body: str) -> str:
    """BODY with each local that is set once, to an expression without a call, replaced by it."""
    limit = 4 * len(body) + 8000       # nested inlining grows fast; the rest stays in locals
    for _ in range(60):
        if len(body) > limit:
            break
        for m in DECL.finditer(body):
            name, init = m.group(2), m.group(4)
            if m.group(1) in ('return', 'goto') or m.group(3):
                continue
            rest = body[:m.start()] + body[m.end():]
            sets = list(re.finditer(rf'(?<![\w.>]){name}\s*((?:[-+*/%&|^]|<<|>>)?=)(?!=)', rest))
            if re.search(rf'(?:\+\+|--|(?<!&)&)\s*{name}\b(?!\s*(?:\[|\.|->))|\b{name}\s*(?:\+\+|--)', rest) \
                    and re.search(rf'(?:\+\+|--)\s*{name}\b|\b{name}\s*(?:\+\+|--)|(?:[(,=]\s*)&\s*{name}\b', rest):
                continue
            if init is not None and not sets:
                value, text = init, rest
            elif init is None and len(sets) == 1 and sets[0].group(1) == '=':
                s = sets[0]
                stop, depth = s.end(), 0
                while stop < len(rest) and not (depth == 0 and rest[stop] in ';,)'):
                    depth += {'(': 1, '[': 1, ')': -1, ']': -1}.get(rest[stop], 0)
                    stop += 1
                value = rest[s.end():stop]
                before = rest[:s.start()].rstrip()
                if rest[stop:stop + 1] == ';' and (before[-1:] in ';{}' or not before):
                    text = rest[:s.start()] + rest[stop + 1:]
                elif rest[stop:stop + 1] == ',' and before[-1:] == '(':
                    text = rest[:s.start()] + rest[stop + 1:]
                else:
                    continue
            elif init is None and not sets and not re.search(rf'\b{name}\b', rest):
                body = rest
                break
            else:
                continue
            if re.search(rf'\b(?!sizeof\b){NAME}\s*\((?!\s*(?:u|s)(?:8|16|32)\b)', value) or \
                    re.search(rf'\b{name}\b', value):
                continue
            t = m.group(1).strip()
            cast = f'({t})' if t in ('u8', 'u16', 's8', 's16') or t.endswith('*') else ''
            body = re.sub(rf'(?<![\w.>]){name}\b', lambda _: f'({cast}({value.strip()}))', text)
            break
        else:
            return body
    return body


def _expressions(body: str):
    """(start, end) of the expression text of each statement and condition."""
    masked, at, start = _blank(body), 0, 0
    for m in re.finditer(r'\b(if|while|switch|for)\s*\(|\breturn\b|[;{}]|\belse\b|\bdo\b|\bcase\b[^:]*:|\bdefault\s*:', masked):
        if m.start() < at:
            continue
        if m.group(0) == ';' and masked[start:m.start()].strip():
            yield start, m.start()
        start = m.end()
        if m.group(1):
            end = _skip_parens(masked, m.end() - 1)
            if m.group(1) == 'for':
                a = m.end()
                for part in masked[a:end - 1].split(';'):
                    if part.strip():
                        yield a, a + len(part)
                    a += len(part) + 1
            else:
                yield m.end(), end - 1
            at = start = end


def _flatten(body: str) -> str:
    """No else after a returning arm, and `v = E;` at the end of every path of `return v;` as a return."""
    for _ in range(20):
        masked = _blank(body)
        for m in re.finditer(r'\}\s*else\s*\{', masked):
            opened = body.rfind('{', 0, m.start())
            if re.search(r'\breturn\b[^;{}]*;\s*$', masked[opened:m.start()]) and \
                    not re.search(r'[)\w]\s*return[^;]*;\s*$', masked[opened + 1:m.start()].rsplit(';', 2)[-2]
                                  if masked[opened + 1:m.start()].count(';') > 1 else ''):
                end = _block_end(body, m.end() - 1)
                if end > 0:
                    body = body[:m.start() + 1] + '\n' + body[m.end():end] + body[end + 1:]
                    break
        else:
            break
    last = re.search(rf'\breturn\s+(?:\((\w+)\))?\s*({NAME})\s*;\s*$', body)
    if not last:
        return body
    name, cast = last.group(2), last.group(1)
    out, found = body, 0
    for m in reversed(list(re.finditer(rf'(?<![\w.>]){name}\s*=(?!=)\s*([^;]+);', body[:last.start()]))):
        at, masked = m.end(), _blank(body)
        while True:
            at += len(masked[at:]) - len(masked[at:].lstrip())
            e = re.match(r'else\s*(?:if\s*\()?', masked[at:])
            if at == last.start():
                break
            if masked[at] == '}':
                at += 1
            elif e and masked[at + e.end() - 1] != '(' and masked[at + e.end():at + e.end() + 1] == '{':
                at = _block_end(body, at + e.end()) + 1
            else:
                return body
        value = f'({cast})({m.group(1)})' if cast else m.group(1)
        out = out[:m.start()] + f'return {value};' + out[m.end():]
        found += 1
    if not found:
        return body
    last = re.search(rf'\breturn\s+(?:\(\w+\))?\s*{name}\s*;\s*$', out)
    return out[:last.start()] + (f'return {name};\n' if re.search(rf'\b{name}\s*=', out) else '')


def _statements(body: str) -> list:
    """BODY as [('if', condition, [then], [else], start, end) | ('text', source, start, end)]."""
    masked = _blank(body)

    def one(i):
        while i < len(masked) and masked[i].isspace():
            i += 1
        if masked[i] == '{':
            out, j = [], i + 1
            while True:
                while masked[j].isspace():
                    j += 1
                if masked[j] == '}':
                    return out, j + 1
                s, j = one(j)
                out += s
        m = re.compile(r'if\s*\(').match(masked, i)
        if m:
            c = _skip_parens(masked, m.end() - 1)
            then, j = one(c)
            e = re.compile(r'\s*else\b').match(masked, j)
            other = []
            if e:
                other, j = one(e.end())
            return [('if', body[m.end():c - 1], then, other, i, j)], j
        j, depth = i, 0
        while depth or masked[j] != ';':
            depth += {'(': 1, '{': 1, ')': -1, '}': -1}.get(masked[j], 0)
            j += 1
        return [('text', body[i:j].strip(), i, j + 1)], j + 1

    out, i = [], 0
    while masked[i:].strip():
        s, i = one(i)
        out += s
    return out


CMP = {'==': int.__eq__, '!=': int.__ne__, '<': int.__lt__, '<=': int.__le__, '>': int.__gt__, '>=': int.__ge__}


@functools.lru_cache(maxsize=None)
def _card_names() -> dict:
    import os
    from gxda import paths
    path = os.path.join(paths.ROOT, 'tmp/generated/include/card_ids.h')
    text = open(path).read() if os.path.exists(path) else ''
    return {int(v): n for n, v in re.findall(r'\b(CARD_\w+) = (\d+)', text)}


def _switches(body: str) -> str:
    """A tree of comparisons of one value whose every path returns a constant, as the switch it was."""
    try:
        tree = _statements(body)
    except (IndexError, RecursionError):
        return body
    consts = {}

    def test(cond):
        """(the value compared, its constants, a function from a value to the condition's truth), or None."""
        try:
            return tested(fold(Parser(cond, set(SIZES)).all()))
        except ParseError:
            return None

    def tested(e):
        if e[0] != 'bin':
            return None
        if e[1] in ('&&', '||'):
            a, b = tested(e[2]), tested(e[3])
            if not a or not b or a[0] != b[0]:
                return None
            both = e[1] == '&&'
            return a[0], a[1] | b[1], lambda v: a[2](v) and b[2](v) if both else a[2](v) or b[2](v)
        c = consts.get(e[3], e[3])
        if e[1] in CMP and c[0] == 'num' and e[2][0] != 'num':
            return e[2], {c[1]}, lambda v: CMP[e[1]](v, c[1])
        return None

    def run(stmts, key, v, seen):
        for s in stmts:
            if s[0] == 'if':
                t = test(s[1])
                if not t or t[0] != key:
                    return None
                seen |= t[1]
                r = run(s[2] if t[2](v) else s[3], key, v, seen)
                if r != '':
                    return r
            elif m := re.fullmatch(r'return\s+(-?\w+)', s[1]):
                return m.group(1)
            elif m := re.fullmatch(rf'({NAME})\s*=\s*([\d\s+*<-]+)', s[1]):
                consts['id', m.group(1)] = fold(Parser(m.group(2), set()).all())
            else:
                return None
        return ''

    def visit(stmts, after):
        for i, s in enumerate(stmts):
            if s[0] != 'if':
                continue
            rest, t = stmts[i + 1:] + after, test(s[1])
            if t and not re.search(r'\w\s*\(', re.sub(r'LOCATION_\w+\(', '', show(t[0]))):
                seen, done, result = set(t[1]), set(), {}
                while seen - done:
                    c = min(seen - done)
                    done.add(c)
                    for v in {max(c - 1, 0), c, c + 1}:
                        result[v] = run([s, *rest], t[0], v, seen)
                if len(seen) > 2 and None not in result.values() and '' not in result.values():
                    base = result[max(result)]
                    cases = [v for v in sorted(result) if result[v] != base]
                    ends = {result[v] for v in cases}
                    # a range wider than its ends cannot be told from two cards
                    if len(ends) == 1 and (result[min(result)] == base or min(result) == 0):
                        names = _card_names() if 'card_number_to_id' in show(t[0]) else {}
                        text = ''.join(f'case {names.get(v, v)}:\n' for v in cases)
                        return s[-2], stmts[-1][-1], f'switch ({show(t[0])}) {{\n{text}return {ends.pop()};\n}}\nreturn {base};'
            for part in (s[2], s[3]):
                if r := visit(part, rest):
                    return r
        return None

    r = visit(tree, [])
    return body[:r[0]] + r[2] + body[r[1]:] if r else body


INCLUDES = ['card_ids.h', 'game/card.h', 'game/duel.h', 'structs/CardEffectArgs.h', 'structs/DuelField.h',
            'structs/Duelist.h', 'structs/EffectContext.h']


NEEDS = {'card_ids.h': None, 'game/card.h': r'\bcard_number_to_id\b|\bcard_stats\b|\bcard_total_number\b|\bCARD_STATS_|\b(?:TYPE|ATTRIBUTE|CATEGORY)_',
         'structs/Duelist.h': r'\bDuelist\[|\bLOCATION_(?:U8_)?CARD\(',
         'structs/DuelField.h': r'\bDUEL_FIELD\b', 'structs/EffectContext.h': r'\bEffectContext\b|\bEFFECT_HANDLER_',
         'structs/CardEffectArgs.h': r'\bCardEffectArgs\b|\bCARD_EFFECT_'}


def prune_includes(src: str) -> str:
    """SRC without those of INCLUDES it takes nothing from."""
    for name, pattern in NEEDS.items():
        used = re.search(pattern, src) if pattern else any(c in _card_names().values() for c in re.findall(r'\bCARD_\w+', src))
        if not used:
            src = src.replace(f'#include "{name}"\n', '')
    return re.sub(r'(#include [^\n]*\n)(?=[a-z])', r'\1\n', src)


def rewrite(src: str, effect: bool = True) -> list[str]:
    """SRC in the project's terms: with its statements as they are, and flattened; empty when nothing was
    recognised.  EFFECT: the first parameter is a card effect's struct CardEffectArgs *."""
    m = None
    for m in re.finditer(rf'^((?:struct\s+)?{NAME}[\s*]+)({NAME})\(([^()]*)\)\s*\{{', src, re.M):
        pass
    if not m:
        return []
    end = _block_end(src, m.end() - 1)
    body = src[m.end():end]
    params = [p.strip() for p in m.group(3).split(',') if p.strip() and p.strip() != 'void']
    types, names = {'Duelist': 'struct Duelist []'}, []
    for p in params:
        pm = re.match(rf'(.*?)({NAME})$', p, re.S)
        if not pm:
            return []
        types[pm.group(2)] = pm.group(1).strip()
        names.append(pm.group(2))
    try:
        local = _local_structs(src[:m.start()])
    except (ParseError, KeyError):
        return []
    for t, n, dims in re.findall(rf'^extern\s+((?:const\s+)?(?:struct\s+)?{NAME})\s+({NAME})((?:\[\w*\])*)', src, re.M):
        types[n] = t + (' []' if dims else '')
    from gxda.structs import layout
    for n in re.findall(r'\b[A-Z]\w+\b', body):
        if n in layout() and n not in types:
            types[n] = f'struct {n}'
    types.setdefault('card_number_to_id', 'u16 []')
    types.setdefault('card_stats', 's32 []')
    args = names[0] if effect and names else None
    # a parameter the draft only uses narrowed is that narrow type
    for n in names[1:]:
        cut = re.findall(rf'(\((?:u16|u8)\)\s*\(?\s*)?\b{n}\b', body)
        if types[n] in ('s32', 'u32', 'int') and cut and all(cut):
            types[n] = 'u16'
    body = _inline(types, body)
    for d in DECL.finditer(body):
        types[d.group(2)] = d.group(1).strip() + (' ' + d.group(3) if d.group(3) else '')
    known = set(SIZES) | {'struct'}
    rw = Rewriter(types, local, args)
    done, last = '', 0
    for a, b in _expressions(body):
        text = body[a:b]
        dm = re.match(rf'\s*(?:struct\s+)?{NAME}[\s*]+{NAME}\s*(?:\[\w+\])*\s*(?:=|$)', text)
        if dm and not text.strip().startswith(tuple(names)) and text.split()[0] in known | {'const', 'register'}:
            if '=' not in dm.group(0):
                continue
            a += dm.end()
            text = body[a:b]
        try:
            tree = fold(Parser(text, known).all())
            new = show(rw.truth(tree) if re.search(r'\b(?:if|while)\s*\($', body[:a]) else rw.go(tree))
        except (ParseError, RecursionError, KeyError, TypeError, StopIteration):
            new = text.strip()
        done += body[last:a] + (' ' if body[a - 1:a] not in '(' else '') + new
        last = b
    done += body[last:]
    if args and 'args->' in done and not re.search(rf'(?<![\w>.]){args}\s*(?:\[|->|\.)|\*\s*{args}\b', done):
        done = re.sub(rf'(?<![\w>.]){args}\b', 'args', done)
        types[args] = 'struct CardEffectArgs *'
        names[0] = 'args'
        types['args'] = types[args]
    elif 'args->' in done:
        return []
    if not re.search(r'args->|Duelist\[|LOCATION_|DUEL_FIELD', done):
        return []
    if len(names) > 1 and re.fullmatch(r'a(rg)?1', names[1]) and f'LOCATION_CARD({names[1]})' in done:
        done = re.sub(rf'\b{names[1]}\b', 'target', done)
        types['target'] = types[names[1]]
        names[1] = 'target'
    sig = ', '.join(f'{types[n]}{"" if types[n].endswith("*") else " "}{n}' for n in names) or 'void'
    externs = [ln for ln in re.findall(r'^extern[^\n]*;', src, re.M)
               if (n := re.search(rf'({NAME})(?:\[\w*\])*\s*(?:\([^)]*\))?;', ln)) and re.search(rf'\b{n.group(1)}\b', done)
               and n.group(1) not in layout() and n.group(1) not in TABLES]
    keep = [src[s.start():_block_end(src, s.end() - 1) + 2] for s in re.finditer(rf'^struct\s+({NAME})\s*\{{', src, re.M)
            if re.search(rf'struct\s+{s.group(1)}\b', done + sig)]
    head = ''.join(f'#include "{i}"\n' for i in INCLUDES) + '\n'.join([*keep, *externs, ''])
    out = []
    flat = _flatten(done)
    plain = _switches(flat)
    # a bitfield is an int in a comparison; the original's fields are compared unsigned about as often
    unsigned = [re.sub(r'(?<![<>])([<>]=?) (\d+)\b(?![uU])', r'\1 \2u', f) for f in (done, plain)]
    unsigned = [re.sub(r'(?<![\w.])(LOCATION_CARD\([^()]*\)\.\w+ [<>]=? )(?!\d)', r'(u32)\1', f) for f in unsigned]
    for form in (done, flat, plain, *unsigned):
        text = head + f'{m.group(1).strip()} {m.group(2)}({sig}) {{{form.rstrip()}\n}}\n'
        if text not in out:
            out.append(text)
    return out


# ---------------------------------------------------------------- names for the numbers of a match

def _enum(header: str, prefix: str) -> dict:
    """{value: name} of the enumerators in src/include/HEADER that start with PREFIX."""
    import os
    from gxda import paths
    text = open(os.path.join(paths.INCLUDE_DIR, header)).read()
    return {int(v, 0): n for n, v in re.findall(rf'\b({prefix}\w+)\s*=\s*(\d+|0x[0-9A-Fa-f]+)\s*,', text)}


def tidy(src: str) -> list:
    """Edits of a matching source that name its numbers and drop decompiler habits, as functions from text
    to text; the caller keeps each one only where the result still matches."""
    zones, events = _enum('game/duel.h', 'ZONE_'), _enum('structs/CardEffectArgs.h', 'CARD_EFFECT_EVENT_')
    steps, cards = _enum('structs/EffectContext.h', 'EFFECT_HANDLER_STEP_'), _card_names()
    flags = {n for s in ('DuelCard', 'CardEffectArgs') for (_, w), (n, _) in fields(s).items() if w == 1}

    def named(pattern, table):
        rx = re.compile(pattern)
        return lambda t: rx.sub(lambda m: m.group(1) + str(table.get(int(m.group(2), 0), m.group(2))), t)

    def unused(t):
        for m in reversed(list(DECL.finditer(t))):
            if m.group(4) is None and m.group(1) != 'return' and len(re.findall(rf'\b{m.group(2)}\b', t)) == 1:
                t = t[:m.start()] + t[m.end():].lstrip('\n')
        return t

    actions = {v: k for v, k in _enum('game/duel.h', 'ACTION_').items() if v < 0x8000}

    def queued(t):
        """The action ids a local holds for QueueAction*(local, ...), player 1's with ACTION_PLAYER_1."""
        for name in set(re.findall(r'\bQueueAction\w*\((\w+)\b', t)):
            for m in reversed(list(re.finditer(rf'\b{name} = (\d+|0x[0-9A-Fa-f]+);', t))):
                v = int(m.group(1), 0)
                low = str(actions.get(v & 0x7FFF, v & 0x7FFF))
                t = t[:m.start(1)] + ('ACTION_PLAYER_1 | ' + low if v & 0x8000 else low) + t[m.end(1):]
            if not re.search(r'\baction\b', t):
                t = re.sub(rf'\b{name}\b', 'action', t)
        return t

    def stats(t):
        """A masked card_stats word as its CARD_STATS_* getter."""
        word = r'(card_stats\[[^\]]*\.card\])'
        for (at, width), (name, _) in fields('CardStats').items():
            mask, get = (1 << width) - 1 << at, f'CARD_STATS_{name.upper()}'
            t = re.sub(rf'\(u32\)\({word} & {mask}\) >> {at}\b', rf'{get}(\1)', t)
            t = re.sub(rf'\({word} & {mask}\) ([!=]=) 0\b', rf'{get}(\1) \2 0', t)
        t = re.sub(r'CARD_STATS_RACE\((.*?\])\) <= 20[uU]?', r'CARD_STATS_IS_MONSTER(\1)', t)
        t = re.sub(r'(CARD_STATS_CATEGORY\(.*?\]\) [!=]= )0\b', r'\1CATEGORY_NORMAL', t)
        if 'CARD_STATS_' in t and 'structs/CardStats.h' not in t:
            t = re.sub(r'(#include "structs/CardEffectArgs.h"\n)', r'\1#include "structs/CardStats.h"\n', t, count=1)
        return t

    n = r'(\d+|0x[0-9A-Fa-f]+)\b(?![uU])'
    import os
    from gxda import jsonc, paths
    takes_card = [f for f, regs in jsonc.load_jsonc(os.path.join(paths.DATA_DIR, 'call_enums.jsonc')).items() if regs.get('r0') == 'card']
    edits = [
        unused,
        queued,
        lambda t: re.sub(r'!\(!((?:\w|->|\.)+(?:\([^()]*(?:\([^()]*\))?[^()]*\))?)\)', r'\1', t),
        lambda t: re.sub(r'!\(\((.*)\)\)\) return', r'!(\1)) return', t),
        lambda t: re.sub(r'\(15 & args->unk_8\)', 'CARD_EFFECT_ARGS_TARGET_COUNT(args)', t),
        named(rf'(->event [!=<>]=? ){n}', events),
        named(rf'(LOCATION_SLOT\(LOCATION_CARD\([^()]*(?:\([^()]*\))?[^()]*\)\.zone\) [!=]= ){n}', zones),
        named(rf'(\b(?:target|location|unk_4|unk_6) [!=]= ){n}', {255: 'LOCATION_NONE'}),
        named(rf'(handler_step [!=]= ){n}', steps),
        named(rf'(card_number_to_id\[[^;\n]*?\.card\] [!=]= ){n}', cards),
        named(rf'(\b(?:{"|".join(takes_card)})\(){n}', cards),
        named(rf'(\bQueueActionParams?\([^,;]*, ){n}', cards),
        lambda t: re.sub(rf'(\.|->)({"|".join(sorted(flags))}) != 0\b', r'\1\2', t),
        lambda t: re.sub(rf'(?<![\w.>)])((?:args->|LOCATION_CARD\([^()]*\)\.)(?:{"|".join(sorted(flags))})) == 0\b', r'!\1', t),
        lambda t: re.sub(r'\b(\w+\([^()]*(?:\([^()]*\)[^()]*)*\)) << 16 != 0', r'(u16)\1', t),
        lambda t: re.sub(r'\b(\w+\([^()]*(?:\([^()]*\)[^()]*)*\)) << 16 == 0', r'!(u16)\1', t),
        lambda t: re.sub(r'\(s32\)(\w+\()', r'\1', t),
        lambda t: re.sub(r'\(u16\)\((\w+\([^;]*\))\);', r'(u16)\1;', t),
        lambda t: re.sub(r'== \(\(?((?:\(.*?\)|[^()])*?)\)? << 7\)? & (?:128|0x80)(?: \| (\w+))?\)', lambda m: '== PLAYER_ZONE('
                         f"{m.group(1).lstrip('(')}, {zones.get(int(m.group(2) or 0), m.group(2)) if (m.group(2) or '0').isdigit() else m.group(2)})", t),
        stats,
        lambda t: re.sub(r'(?<=case )(\d+)(?=:)', lambda m: cards.get(int(m.group(1)), m.group(1)), t)
        if re.findall(r'\bswitch \((.*)\)', t) and all('card_number_to_id' in x for x in re.findall(r'\bswitch \((.*)\)', t)) else t,
        lambda t: re.sub(r'\b0x([0-9A-Fa-f]{1,4})\b(?=[,;)])', lambda m: str(int(m.group(1), 16)), t),
    ]
    if 'handler_step' in src:
        edits.append(named(rf'(\breturn ){n}(?=;)', {k: v for k, v in steps.items() if k}))
    return edits + [prune_includes]
