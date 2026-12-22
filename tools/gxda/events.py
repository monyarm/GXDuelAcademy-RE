"""Event scripts: decoding, the .evt text form and encoding.

ROM (file offsets): 0x13EB200 u16 table, one per event index: start of the
event's script in u16 units from 0x13EBB90, the command stream, which ends
at 0x13F6012.  Events are cut at every distinct start (several indices can
share one) and kept in ROM order, which is also the order of their first
index.  Opcodes and param types: src/data/event_opcodes.jsonc.

.evt form, one file per start, src/data/events/<first index>.evt:
  .entries 10 11             event indices starting here
  music 0x0020               a step command
  !npc_place? 0x4501 0x0101  an immediate command
  goto @0028                 a script param (event index)
  say [2001] "Sweet!#n..." jaden   a text param: [id] and its text
Numbers are written 0x...; "int" params in decimal; a "count" param in
decimal and left out when it is 1 (the last param); a "len" param (the
number of params after it) is not written at all; a param with an enum type (character, room,
pack, card, card_ordinal, position, period, music, sound, flag) is written as the name's slug when it has one, and a
"card_signed" param as +card (bit 15 set) or -card.  Anything after '#' is
a comment (outside quotes).  The text of a text param is the source of
that id's string in the text pool (gxda/textpool.py); inside quotes only
\" is an escape.  A param whose id has no string of its own is a plain
number: it shows the next id's string.
  .text [3148] "..."         a string no command uses (cut lines, or read by
                             code); encodes to nothing"""

import os
import re
import struct

from gxda import cards, characters, duels, jsonc, locations, paths, rom, shop, textcodec, textpool, tokens
from gxda.slug import unique_slugs

TABLE, STREAM, END = 0x13EB200, 0x13EBB90, 0x13F6012
LAYOUTS = {
    'us': (TABLE, STREAM, END),
    'eu': (TABLE, STREAM, END),
    'jp': (0x1417290, 0x1417C20, 0x14220A2),
}
COUNT = (STREAM - TABLE) // 2
DIR = os.path.join(paths.DATA_DIR, 'events')
DIR_JP = os.path.join(DIR, 'jp')
REGISTRY = os.path.join(paths.DATA_DIR, 'event_opcodes.jsonc')
FLAGS = os.path.join(paths.DATA_DIR, 'flags.jsonc')
MUSIC_TABLE, SOUND_TABLE, SOUND_END = 0x5EF594, 0x5EF5F4, 0x5EF640   # sound_misc_tables
MUSIC_COUNT, SOUND_COUNT = (SOUND_TABLE - MUSIC_TABLE) // 2, (SOUND_END - SOUND_TABLE) // 2


def registry() -> dict:
    """(immediate, opcode) -> spec, and name -> (immediate, opcode)."""
    raw = jsonc.load_jsonc(REGISTRY)
    spec = {(mode == 'immediate', int(op)): s for mode in ('step', 'immediate') for op, s in raw[mode].items()}
    return spec


def enums() -> dict:
    """type -> (value -> name, name -> value)."""
    def make(pairs):
        pairs = [(v, n) for v, n in pairs if n]
        names = unique_slugs([n for _, n in pairs])
        fwd = {v: n for (v, _), n in zip(pairs, names)}
        return fwd, {n: v for v, n in fwd.items()}
    card_list = cards.load()
    raw = jsonc.load_jsonc(REGISTRY)
    out = {name: make(enumerate(values)) for name, values in raw.get('enums', {}).items()}
    out |= {
        'character': make((i, c.get('en_short') or c.get('en')) for i, c in enumerate(characters.load())),
        'room': make((r['code'], r['display_name']) for r in locations.load()),
        'pack': make(enumerate(p['name'] for p in shop.packs())),
        'card': make((i + 1, c['name']) for i, c in enumerate(card_list)),
        'card_ordinal': make([(c['ordinal'], c['name']) for c in card_list]
                             + [(t['ordinal'], t['name'] or f"token_{t['ordinal']}") for t in tokens.load()]),
    }
    # music / sound params index tables in the sound engine data: index -> song
    # (song_NN = src/audio/music/song_NN.mid) or sound effect; 0 stops, music 1
    # picks the day-of-week song
    songs = struct.unpack(f'<{MUSIC_COUNT}H', rom.read(MUSIC_TABLE, 2 * MUSIC_COUNT))
    sfx = struct.unpack(f'<{SOUND_COUNT}H', rom.read(SOUND_TABLE, 2 * SOUND_COUNT))
    out['music'] = make([(0, 'stop'), (1, 'weekday_song')] + [(i, f'song_{songs[i]:02d}') for i in range(2, MUSIC_COUNT)])
    out['sound'] = make([(0, 'stop')] + [(i, f'sfx_{sfx[i]:02d}') for i in range(1, SOUND_COUNT)])
    out['flag'] = make((int(k), v) for k, v in jsonc.load_jsonc(FLAGS).items())
    duel = duels.names(duels.load())
    out['duel'] = duel, {n: i for i, n in duel.items()}
    for name, extra in raw.get('enum_extra', {}).items():
        for v, n in extra.items():
            out[name][0][int(v)] = n
            out[name][1][n] = int(v)
    return out


def _format(t: str, v: int, en: dict) -> str:
    if t in ('int', 'count', 'text') or (t in ('flag', 'duel') and v not in en[t][0]):
        return str(v)
    if t == 'script':
        return f'@{v:04d}'
    if t == 'card_signed':
        name = en['card'][0].get(v & 0x7FFF)
        if name:
            return ('+' if v & 0x8000 else '-') + name
    elif t in en and v in en[t][0]:
        return en[t][0][v]
    return f'0x{v:04X}'


def _value(t: str, w: str, en: dict, where: str) -> int:
    if t in ('int', 'count', 'len') or (t in ('text', 'flag', 'duel') and w.isdigit()):
        return int(w, 0)
    if w.startswith('@'):
        return int(w[1:], 10)
    if w.startswith('0x'):
        return int(w, 16)
    if t == 'card_signed' and w[:1] in '+-':
        assert w[1:] in en['card'][1], f'{where}: unknown card {w[1:]}'
        return en['card'][1][w[1:]] | (0x8000 if w[0] == '+' else 0)
    assert t in en and w in en[t][1], f'{where}: {w!r} is not a {t}'
    return en[t][1][w]


def layout(region: str = 'us'):
    table, stream, end = LAYOUTS[region]
    return table, stream, end


def directory(region: str = 'us') -> str:
    return DIR if region == 'us' else os.path.join(DIR, region)


def text(tid: int, region: str = 'us') -> str | None:
    """ROM text of a pool id (None for an id without a string of its own)."""
    off = textpool.real_ids(region).get(tid)
    return None if off is None or not tid else textpool.rom_text(off, region)


def _quote(t: str) -> str:
    return '"' + t.replace('"', '\\"') + '"'


def _tokens(line: str, where: str) -> list[str]:
    """Words and "quoted strings" (kept with their quotes); '#' outside
    quotes starts a comment."""
    out, i = [], 0
    while i < len(line):
        c = line[i]
        if c.isspace():
            i += 1
        elif c == '#':
            break
        elif c == '"':
            j, buf = i + 1, []
            while j < len(line) and line[j] != '"':
                if line[j] == '\\' and line[j + 1:j + 2] == '"':
                    j += 1
                buf.append(line[j])
                j += 1
            assert j < len(line), f'{where}: unterminated string'
            out.append('"' + ''.join(buf))
            i = j + 1
        else:
            j = i
            while j < len(line) and not line[j].isspace() and line[j] != '"':
                j += 1
            out.append(line[i:j])
            i = j
    return out


def decode(region: str = 'us') -> list[dict]:
    """[{entries: [index...], commands: [(immediate, op, [params])]}] in ROM order."""
    table, stream, end = layout(region)
    starts = struct.unpack(f'<{COUNT}H', rom.read_region(region, table, 2 * COUNT))
    entries = {}
    for i, s in enumerate(starts):
        entries.setdefault(s, []).append(i)
    data = rom.read_region(region, stream, end - stream)
    order = sorted(entries) + [len(data) // 2]
    out = []
    for s, nxt in zip(order, order[1:]):
        cmds, p = [], s
        while p < nxt:
            h = struct.unpack_from('<H', data, 2 * p)[0]
            n = h >> 12
            assert n, f'zero-length command at +{2 * p:#x}'
            cmds.append((bool(h & 0x800), h & 0x7FF, list(struct.unpack_from(f'<{n - 1}H', data, 2 * p + 2))))
            p += n
        assert p == nxt, f'command crosses the start of the next event at {nxt}'
        out.append({'entries': entries[s], 'commands': cmds})
    return out


def _types(spec: dict, n: int) -> list:
    t = list(spec.get('params', []))
    return (t + [spec.get('rest', 'num')] * n)[:n]


def _unpack(t: dict, v: int) -> list[int] | None:
    """Field values of a packed param, or None if its fields do not cover v."""
    vals = [(v >> f[1] & (1 << f[2]) - 1) - (f[3] if len(f) > 3 else 0) for f in t['pack']]
    return vals if _pack(t, vals) == v else None


def _pack(t: dict, vals: list[int]) -> int:
    return sum((x + (f[3] if len(f) > 3 else 0)) << f[1] for f, x in zip(t['pack'], vals))


def used_texts(event: dict, spec: dict) -> list[int]:
    """The ids of an event's text params."""
    return [v for imm, op, params in event['commands']
            for t, v in zip(_types(spec.get((imm, op), {}), len(params)), params) if t == 'text']


def to_text(event: dict, spec: dict, en: dict, texts=text, unused: tuple = (), resolve=textpool.resolve) -> str:
    """`unused`: ids of strings no command uses, written as .text lines."""
    lines = ['.entries ' + ' '.join(map(str, event['entries']))]
    for imm, op, params in event['commands']:
        s = spec.get((imm, op), {})
        name = ('!' if imm else '') + s.get('name', f'op_{op}')
        args, note = [], ''
        types = _types(s, len(params))
        for k, (t, v) in enumerate(zip(types, params)):
            if isinstance(t, dict):
                vals = _unpack(t, v)
                assert vals is not None, f'{name}: 0x{v:04X} has bits outside its packed fields'
                args += [_format(f[0], x, en) for f, x in zip(t['pack'], vals)]
                continue
            if t == 'text' and (tx := texts(v)) is not None:
                args += [f'[{v}]', _quote(tx)]
                continue
            if t == 'text' and v:
                note = f'   # shows [{resolve(v)}]'
            if t == 'len':
                assert v == len(params) - k - 1, f'{name}: length param {v} does not match'
                continue
            if t == 'count' and v == 1 and k == len(params) - 1:
                continue
            args.append(_format(t, v, en))
        lines.append(' '.join([name] + args) + note)
    lines += [f'.text [{i}] {_quote(texts(i))}' for i in unused]
    return '\n'.join(lines) + '\n'


def parse(src: str, spec: dict, en: dict, where: str, texts: dict | None = None) -> dict:
    """Inverse of to_text.  The text of each text param goes into `texts`
    (id -> text; an id given twice must keep the same text)."""
    by_name = {(key[0], s['name']): key for key, s in spec.items()}
    entries, cmds = None, []
    for ln, line in enumerate(src.splitlines(), 1):
        words = _tokens(line, f'{where}:{ln}')
        if not words:
            continue
        joined = []                             # "[id]" + "text" -> one text param
        for w in words:
            if w.startswith('"') and joined and re.fullmatch(r'\[\d+\]', joined[-1]):
                tid = int(joined[-1][1:-1])
                if texts is not None:
                    assert texts.setdefault(tid, w[1:]) == w[1:], \
                        f'{where}:{ln}: text [{tid}] differs from its other uses'
                joined[-1] = str(tid)
            else:
                joined.append(w)
        words = joined
        if words[0] == '.entries':
            entries = [int(w) for w in words[1:]]
            continue
        if words[0] == '.text':
            assert len(words) == 2 and words[1].isdigit(), f'{where}:{ln}: expected .text [id] "text"'
            continue
        imm = words[0].startswith('!')
        name = words[0].lstrip('!')
        if (m := re.fullmatch(r'op_(\d+)', name)):
            key = (imm, int(m.group(1)))
        else:
            assert (imm, name) in by_name, f'{where}:{ln}: unknown command {words[0]}'
            key = by_name[(imm, name)]
        sp, words, params, at = spec.get(key, {}), words[1:], [], f'{where}:{ln}'
        declared, k, len_at = sp.get('params', []), 0, None
        while k < len(words) or len(params) < len(declared):
            t = declared[len(params)] if len(params) < len(declared) else sp.get('rest', 'num')
            if t == 'len':                      # derived: number of params after it
                len_at = len(params)
                params.append(0)
            elif isinstance(t, dict):
                n = len(t['pack'])
                assert k + n <= len(words), f'{at}: {name} needs {n} values for a packed param'
                params.append(_pack(t, [_value(f[0], w, en, at) for f, w in zip(t['pack'], words[k:k + n])]))
                k += n
            elif k < len(words):
                params.append(_value(t, words[k], en, at))
                k += 1
            elif t == 'count':                  # default count
                params.append(1)
            else:
                raise AssertionError(f'{at}: {name} is missing params')
        if len_at is not None:
            params[len_at] = len(params) - len_at - 1
        assert len(params) < 15, f'{where}:{ln}: too many params'
        cmds.append((key[0], key[1], params))
    assert entries, f'{where}: missing .entries'
    return {'entries': entries, 'commands': cmds}


def encode(event: dict) -> bytes:
    out = bytearray()
    for imm, op, params in event['commands']:
        out += struct.pack('<H', (len(params) + 1) << 12 | (0x800 if imm else 0) | op)
        out += struct.pack(f'<{len(params)}H', *params)
    return bytes(out)
