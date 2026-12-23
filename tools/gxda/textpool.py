"""Text pool: the strings shown by text id (GameUiStringById).

ROM (file offsets): strings from 0x13F6DF0 (EVENT_DATA), each .asciz padded
to 2 bytes, in id order; the u32 offset table at 0x14280B0 has one entry
per id.  An id without a string of its own takes the next string's offset,
so ids and offsets follow from the strings and nothing else is stored.

Owners of each id's text: the event scripts (text params and ".text" lines
in src/data/events/*.evt), the id runs listed in src/data/text_pool.jsonc,
whose strings another generator owns, and src/data/text_pool.json
(gitignored, ROM-derived) for the rest: {id: text}, a list of lines when it
holds "#n"."""

import functools
import json
import os
import struct

from gxda import cdata, jsonc, paths, rom, textcodec

BASE, TABLE = 0x13F6DF0, 0x14280B0
BASE_JP, TABLE_JP = 0x1422E80, 0x145A1F0
COUNT = 0x11AB      # ids in the original ROM
REGIONS = {
    'us': (BASE, TABLE, 'text_pool.json'),
    'eu': (BASE, TABLE, 'text_pool.json'),
    'jp': (BASE_JP, TABLE_JP, 'text_pool_jp.json'),
}
JSON = os.path.join(paths.DATA_DIR, 'text_pool.json')
JSON_JP = os.path.join(paths.DATA_DIR, 'text_pool_jp.json')
REGISTRY = os.path.join(paths.DATA_DIR, 'text_pool.jsonc')


@functools.cache
def offsets(region: str = 'us') -> tuple[int, ...]:
    _, table, _ = REGIONS[region]
    return struct.unpack(f"<{COUNT}I", rom.read_region(region, table, 4 * COUNT))


@functools.cache
def real_ids(region: str = 'us') -> dict:
    """{id with a string of its own: its offset}: the last id of each offset."""
    return {i: o for o, i in {o: i for i, o in enumerate(offsets(region))}.items()}


def resolve(tid: int, region: str = 'us') -> int:
    """The id whose string `tid` shows."""
    return next(i for i in range(tid, COUNT) if i in real_ids(region))


def rom_text(off: int, region: str = 'us') -> str:
    base = REGIONS[region][0]
    data = rom.read_region(region, base + off, 0x1000)
    raw = data[:data.index(b'\0')]
    return textcodec.decode_glyphs(raw) if region == 'jp' else textcodec.decode(raw)


def runs(region: str = 'us') -> dict:
    """{first id: CData of the strings another generator owns, one label per string}; each
    string takes the next id."""
    import format_characters
    import format_location_titles
    with open(os.path.join(paths.DATA_DIR, 'characters.json'), encoding='utf-8') as f:
        characters = json.load(f)
    data = {
        'location_areas': lambda: format_location_titles.area_cdata(region),
        'location_titles': lambda: format_location_titles.title_cdata(region),
        'duel_replies': lambda: format_characters.duel_replies_cdata(characters, region)[0],
    }
    return {int(first): data[name]() for first, name in jsonc.load_jsonc(REGISTRY)['runs'].items()}


@functools.cache
def labels() -> dict:
    """{id: label} of the texts code names."""
    return {int(i): name for i, name in jsonc.load_jsonc(REGISTRY)['labels'].items()}


def label(tid: int) -> str:
    return labels().get(tid, f'text_{tid}')


def run_ids(region: str = 'us') -> set:
    return {first + k for first, cd in runs(region).items() for k in range(len(cd.label_names()))}


def pool_cdata(texts: dict, run_data: dict, region: str) -> tuple[cdata.CData, list]:
    """The strings in id order (labels as label() gives them, a run's strings keep theirs) and every id's
    offset."""
    pool, offs = cdata.CData().label('EVENT_DATA'), {}
    in_runs = {first + k for first, cd in run_data.items() for k in range(len(cd.label_names()))}
    assert not (both := in_runs & texts.keys()), f'text ids with two owners: {sorted(both)}'
    for i in sorted(texts.keys() | run_data.keys()):
        if i in run_data:
            start = pool.byte_count()
            pool.append(run_data[i])
            offs.update((i + k, start + run_data[i].label_offset(label))
                        for k, label in enumerate(run_data[i].label_names()))
        else:
            offs[i] = pool.byte_count()
            pool.label(label(i)).text(texts[i], region)
    out = []
    for i in range(max(offs), -1, -1):
        out.append(offs.get(i, out[-1] if out else None))
    return pool, out[::-1]
