"""Event scripts in the ROM: decoding and encoding, and the names of the values they use.  Their
source form is in gxda/eventfile.py.

ROM (file offsets): 0x13EB200 u16 table, one per event index: start of the event's script in u16
units from 0x13EBB90, the command stream, which ends at 0x13F6012.  Events are cut at every distinct
start (several indices can share one) and kept in ROM order, which is also the order of their first
index.  Opcodes and param types: src/data/event_opcodes.jsonc."""

import functools
import json
import os
import struct

from gxda import cards, characters, duels, jsonc, locations, paths, rom, shop, tokens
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
AUDIO_NAMES = os.path.join(paths.DATA_DIR, 'audio_names.jsonc')
MUSIC_TABLE, SOUND_TABLE, SOUND_END = 0x5EF594, 0x5EF5F4, 0x5EF640   # sound_misc_tables
MUSIC_COUNT, SOUND_COUNT = (SOUND_TABLE - MUSIC_TABLE) // 2, (SOUND_END - SOUND_TABLE) // 2


@functools.cache
def registry() -> dict:
    """(immediate, opcode) -> spec, and name -> (immediate, opcode)."""
    raw = jsonc.load_jsonc(REGISTRY)
    spec = {(mode == 'immediate', int(op)): s for mode in ('step', 'immediate') for op, s in raw[mode].items()}
    return spec


@functools.cache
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
        'character': make((i, c.get('slug') or c.get('en_short') or c.get('en')) for i, c in enumerate(characters.load())),
        'room': make((r['code'], r['display_name']) for r in locations.load()),
        'pack': make(enumerate(p['name'] for p in shop.packs())),
        'card': make((i + 1, c['name']) for i, c in enumerate(card_list)),
        'card_ordinal': make([(c['ordinal'], c['name']) for c in card_list]
                             + [(t['ordinal'], t['name'] or f"token_{t['ordinal']}") for t in tokens.load()]),
    }
    with open(os.path.join(paths.DATA_DIR, 'strings', '05_rank_system.json'), encoding='utf-8') as f:
        titles = [e['label'] for e in json.load(f)['entries'] if e.get('label', '').startswith('rank_title_')]
    out['rank'] = make(enumerate((t.removeprefix('rank_title_') for t in titles), 1))
    # music / sound params index tables in the sound engine data: index -> song
    # or sound effect number, which is what the C code passes ('song', 'sfx'); 0
    # stops, music 1 picks the song of the weekday or the weekend
    audio = jsonc.load_jsonc(AUDIO_NAMES)
    out['song'], out['sfx'] = make(enumerate(audio['music'])), make(enumerate(audio['sound']))
    songs = struct.unpack(f'<{MUSIC_COUNT}H', rom.read(MUSIC_TABLE, 2 * MUSIC_COUNT))
    sfx = struct.unpack(f'<{SOUND_COUNT}H', rom.read(SOUND_TABLE, 2 * SOUND_COUNT))
    out['music'] = make([(0, 'stop'), (1, 'song_of_the_day')] + [(i, audio['music'][songs[i]]) for i in range(2, MUSIC_COUNT)])
    out['sound'] = make([(0, 'stop')] + [(i, audio['sound'][sfx[i]]) for i in range(1, SOUND_COUNT)])
    out['flag'] = make(enumerate(jsonc.load_jsonc(FLAGS)))
    duel = duels.names(duels.load())
    out['duel'] = duel, {n: i for i, n in duel.items()}
    for name, extra in raw.get('enum_extra', {}).items():
        for v, n in extra.items():
            names, numbers = out.setdefault(name, ({}, {}))
            names[int(v)], numbers[n] = n, int(v)
    return out


def layout(region: str = 'us'):
    table, stream, end = LAYOUTS[region]
    return table, stream, end


def directory(region: str = 'us') -> str:
    return DIR if region == 'us' else os.path.join(DIR, region)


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


def types(spec: dict, n: int) -> list:
    t = list(spec.get('params', []))
    return (t + [spec.get('rest', 'num')] * n)[:n]


def unpack(t: dict, v: int) -> list[int] | None:
    """Field values of a packed param, or None if its fields do not cover v."""
    vals = [(v >> f[1] & (1 << f[2]) - 1) - (f[3] if len(f) > 3 else 0) for f in t['pack']]
    return vals if pack(t, vals) == v else None


def pack(t: dict, vals: list[int]) -> int:
    return sum((x + (f[3] if len(f) > 3 else 0)) << f[1] for f, x in zip(t['pack'], vals))


def used_texts(event: dict, spec: dict) -> list[int]:
    """The ids of an event's text params."""
    return [v for imm, op, params in event['commands']
            for t, v in zip(types(spec.get((imm, op), {}), len(params)), params) if t == 'text']


def encode(event: dict) -> bytes:
    out = bytearray()
    for imm, op, params in event['commands']:
        assert len(params) < 15 and all(0 <= v < 0x10000 for v in params), f'command {op}: a value is too large, or too many: {params}'
        out += struct.pack('<H', (len(params) + 1) << 12 | (0x800 if imm else 0) | op)
        out += struct.pack(f'<{len(params)}H', *params)
    return bytes(out)
