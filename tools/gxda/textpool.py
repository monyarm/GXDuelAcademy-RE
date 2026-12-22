"""Text pool: the strings shown by text id (GameUiStringById).

ROM (file offsets): strings from 0x13F6DF0 (EVENT_DATA), each .asciz padded
to 2 bytes, in id order; the u32 offset table at 0x14280B0 has one entry
per id 0..COUNT-1 (an unused id repeats the previous id's offset).

Owners of each id's text: the event scripts (ids used as text params,
text inline in src/data/events/*.evt), the generated includes listed in
src/data/text_pool.jsonc, and src/data/text_pool.json (gitignored,
ROM-derived) for the rest: a list by id of text (a list of lines when it
holds "#n"), null = same string as the previous id, or {"owner": ...}."""

import functools
import os
import re
import struct

from gxda import jsonc, paths, rom, textcodec

BASE, TABLE = 0x13F6DF0, 0x14280B0
BASE_JP, TABLE_JP = 0x1422E80, 0x145A1F0
COUNT = 0x11AB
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


def rom_text(off: int, region: str = 'us') -> str:
    base = REGIONS[region][0]
    data = rom.read_region(region, base + off, 0x1000)
    raw = data[:data.index(b'\0')]
    return textcodec.decode_glyphs(raw) if region == 'jp' else textcodec.decode(raw)


def includes() -> dict:
    """first id -> generated include file name."""
    return {int(k): v for k, v in jsonc.load_jsonc(REGISTRY)['includes'].items()}


def include_labels(name: str) -> list[str]:
    """Labels of a generated include, one per string, in order."""
    with open(paths.generated(name), encoding='utf-8') as f:
        return re.findall(r'^([A-Za-z_]\w*):', f.read(), re.M)
