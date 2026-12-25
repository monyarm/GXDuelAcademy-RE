"""Speech and other texts of the .evt files <-> the game's text codes (docs/RE/research/event_format.md).

A text is a list of lines: (expression, text, mark), where mark is '', 'pause' (#k),
'break' (#r, the box is cleared) or 'close' (#r#e); #n follows a line without one."""

import functools
import re
import textwrap

from gxda import cards, events

# "name" and "meeting" are the colours of names and meeting places in mails
COLOURS = {'red': '$C2', 'cyan': '$C3', 'gold': '$C4', 'hint': '@3', 'name': '@1', 'meeting': '@2'}
CODES = {'plain': '$C1', 'pause': '#k', 'break': '#r'}      # colours off; the marks inside a menu text
NOTE = '\u266a'               # US texts have it as "$t", JP texts as the character
MARKS = {'': '', 'pause': '#k', 'break': '#r', 'close': '#r#e'}
CODE = re.compile(r'''\{\{.*?\}\}                      # a user glyph, kept as it is
    | \$C(?P<colour>[1-4]) | @(?P<at>[1-7]) | \$p(?P<short>\d\d) | \$P(?P<full>\d\d) | \$s(?P<place>\d\d)
    | \$S(?P<area>\d\d) | \$l(?P<rank>\d\d) | \$(?P<own>[LY]) | \$y(?P<dorm>\d) | \$m(?P<string>\d{5})
    | \$c(?P<card>\d{4}) | \$(?P<note>t) | \#>0_(?P<face>\d\d\d) | \#>1_(?P<shake>\d{4}) | \#>2_(?P<sfx>\d{3}) | [#$@].?''', re.X)
MARKUP = re.compile(r'\{\{.*?\}\}|\{(?P<brace>[^{}]*)\}|<(?P<card>\w+)>|\[(?P<name>[a-z][a-z0-9_]+)\]')


def quote(s: str) -> str:
    return '"' + s.replace('"', '\\"') + '"'


def _end(colour: str) -> str:
    return '@7' if COLOURS[colour][0] == '@' else '$C1'


def _named(code: str) -> str:
    return '{' + next((n for n, c in CODES.items() if c == code), 'raw ' + code) + '}'


@functools.cache
def _card_names(region: str) -> dict:
    """slug -> plain name."""
    by_ordinal = {c['ordinal']: c for c in cards.load()}
    return {slug: by_ordinal[o]['name_jp' if region == 'jp' else 'name']
            for o, slug in events.enums()['card_ordinal'][0].items() if o in by_ordinal}


@functools.cache
def _typed_names() -> tuple:
    """Pattern of the card names a US text may spell out, and name -> slug."""
    slugs = {n: s for s, n in reversed(_card_names('us').items()) if len(n) > 3}
    return re.compile(r'(?<![A-Za-z])(' + '|'.join(map(re.escape, sorted(slugs, key=len, reverse=True))) + ')(?![A-Za-z])'), slugs


def _decode_line(s: str, open_colour: list, region: str) -> str:
    en = events.enums()

    def name(kind, v, form='{}'):
        n = en[kind][0].get(int(v))
        return n and '{' + form.format(n) + '}'

    def code(m):
        c = m[0]
        if c.startswith('{{'):
            return c
        g = {k: v for k, v in m.groupdict().items() if v is not None}
        kind, v = next(iter(g.items()), (None, None))
        out = None
        if kind in ('colour', 'at'):
            start = next((n for n, x in COLOURS.items() if x == c), None)
            if start and not open_colour:
                open_colour.append(start)
                out = '{' + start + '}'
            elif open_colour and c == _end(open_colour[0]):
                open_colour.clear()
                out = '{/}'
        elif kind in ('short', 'full'):
            out = name('character', v, '{}' if kind == 'short' else '{} full')
            if int(v) == 0:
                out = '{player}' if kind == 'short' else '{player full}'
        elif kind == 'place':
            out = name('room', v)
        elif kind == 'area':
            out = name('room', v, 'area {}')
        elif kind in ('rank', 'dorm'):
            out = name(kind, v, kind + ' {}')
        elif kind == 'own':
            out = '{rank}' if v == 'L' else '{dorm}'
        elif kind == 'note':
            out = NOTE
        elif kind == 'string':
            out = f"{{string {en['string'][0].get(int(v), int(v))}}}"
        elif kind == 'card':
            n = en['card_ordinal'][0].get(int(v))
            out = n and f'<{n}>'
        elif kind == 'face' and int(v[2]) in en['expression'][0]:
            who = 'player' if v[:2] == '00' else en['character'][0].get(int(v[:2]))
            out = who and f"{{face {who} {en['expression'][0][int(v[2])]}}}"
        elif kind == 'shake':
            out = f'{{shake {int(v[:2])} {int(v[2:])}}}'
        elif kind == 'sfx':
            out = name('sound', v, 'sfx {}')
        return out or _named(c)

    # names first: the markup contains none
    if region != 'jp':
        pattern, slugs = _typed_names()
        s = pattern.sub(lambda m: f'\0{slugs[m[0]]}\1', s)
    return CODE.sub(code, s).replace('\0', '[').replace('\1', ']')


def decode(code: str, speaker: int = 0, region: str = 'us') -> list:
    """The lines of a text; its codes in the markup of the .evt files."""
    en, close = events.enums(), code.endswith('#r#e')
    parts = re.split('(#[nrk])', code[:-4] if close else code)
    lines, colour = [], []
    for s, sep in zip(parts[::2], parts[1::2] + ['']):
        expr = ''
        m = re.match(r'#>0_(\d\d)(\d)', s)
        if m and speaker and int(m[1]) == speaker and int(m[2]) in en['expression'][0]:
            expr, s = en['expression'][0][int(m[2])], s[7:]
        lines.append((expr, _decode_line(s, colour, region), {'#k': 'pause', '#r': 'break'}.get(sep, '')))
    if len(lines) > 1 and lines[-1] == ('', '', '') and lines[-2][2]:
        lines.pop()                     # nothing after the last pause or break
    if close:
        lines[-1] = (*lines[-1][:2], 'close')
    return lines


def inline(code: str, region: str = 'us') -> str:
    """A text on one line, for the texts that are not speech."""
    colour = []
    return ''.join(_named(s) if re.fullmatch('#[nrke]', s) else _decode_line(s, colour, region)
                   for s in re.split('(#[nrke])', code))


def encode(lines: list, speaker: int = 0, region: str = 'us', where: str = '') -> str:
    """Inverse of decode."""
    en, colour, out = events.enums(), [], ''

    def value(kind, n):
        assert n in en[kind][1], f'{where}: {n!r} is not a {kind}'
        return en[kind][1][n]

    def markup(m):
        if m[0].startswith('{{'):
            return m[0]
        if m['card']:
            return f"$c{value('card_ordinal', m['card']):04d}"
        if m['name']:
            assert m['name'] in _card_names(region), f"{where}: unknown card [{m['name']}]"
            return _card_names(region)[m['name']]
        word, _, rest = m['brace'].partition(' ')
        if word == 'raw':
            return rest
        if word == '/':
            assert colour, f'{where}: {{/}} without a colour before it'
            return _end(colour.pop())
        if word in CODES and not rest:
            return CODES[word]
        if word in COLOURS and not rest:
            assert not colour, f'{where}: {{{word}}} inside {{{colour[0]}}}'
            colour.append(word)
            return COLOURS[word]
        args = rest.split()
        if word in ('shake', 'sfx', 'string', 'face', 'area'):
            assert len(args) == (2 if word in ('shake', 'face') else 1), f'{where}: wrong number of values in {m[0]}'
        if word == 'shake':
            return f'#>1_{int(args[0]):02d}{int(args[1]):02d}'
        if word == 'sfx':
            return f"#>2_{value('sound', args[0]):03d}"
        if word == 'string':
            return f"$m{int(en['string'][1].get(args[0], args[0])):05d}"
        if word == 'face':
            who = 0 if args[0] == 'player' else value('character', args[0])
            return f"#>0_{who:02d}{value('expression', args[1])}"
        if word == 'area':
            return f"$S{value('room', args[0]):02d}"
        if word in ('rank', 'dorm'):
            return (f"$l{value('rank', rest):02d}" if word == 'rank' else f"$y{value('dorm', rest)}") if rest else \
                {'rank': '$L', 'dorm': '$Y'}[word]
        if rest in ('', 'full'):
            if word == 'player' or word in en['character'][1]:
                return f"${'P' if rest else 'p'}{0 if word == 'player' else en['character'][1][word]:02d}"
            if word in en['room'][1] and not rest:
                return f"$s{en['room'][1][word]:02d}"
        raise AssertionError(f'{where}: unknown code {m[0]}')

    for i, ln in enumerate(lines):
        if i:
            assert lines[i - 1][2] != 'close', f'{where}: text after "close"'
            out += '#n' * (not lines[i - 1][2])
        expr, s, mark = ln
        assert not expr or speaker, f'{where}: an expression needs a speaker'
        out += (f"#>0_{speaker:02d}{value('expression', expr)}" if expr else '') + MARKUP.sub(markup, s if region == 'jp' else s.replace(NOTE, '$t')) + MARKS[mark]
    return out


COLUMNS, ROWS = 38, 4       # the speech box: half-width characters of the 12px font, and rows


def overlong(code: str) -> int:
    """The most rows a speech shows without a pause, where they do not fit the box; else 0."""
    names = events.enums()['character'][0]
    s = re.sub(r'\$[pP](\d\d)', lambda m: names.get(int(m[1]), 'x' * 8), code)
    s = re.sub(r'#>0_\d{3}|#>1_\d{4}|#>2_\d{3}|\$C\d|@[1-7]|#e|\{\{.*?\}\}', '', s)
    s = re.sub(r'\$[a-zA-Z]\d*', 'x' * 8, s)
    wide = re.sub(r'[^\x00-\xff]', 'xx', s)        # full-width characters take two columns
    rows = max(sum(len(textwrap.wrap(line, COLUMNS)) or 1 for line in part.split('#n')) for part in re.split('#[rk]', wide))
    return rows if rows > ROWS else 0


def decode_mail(code: str, region: str = 'us') -> str:
    """A PDA mail text: SimpleTextFormatProcessor reads "$m" as the meeting place and "$p" without a
    number as the player.  Its "#n" stay."""
    return '#n'.join(inline(s, region).replace('{raw $m}', '{place}').replace('{raw $p}', '{player}')
                     for s in code.split('#n'))


def encode_mail(s: str, region: str = 'us', where: str = '') -> str:
    return encode([('', s.replace('{place}', '{raw $m}').replace('{player}', '{raw $p}'), '')], 0, region, where)
