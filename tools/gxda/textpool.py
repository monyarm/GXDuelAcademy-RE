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
COUNT = 0x11AB
JSON = os.path.join(paths.DATA_DIR, 'text_pool.json')
REGISTRY = os.path.join(paths.DATA_DIR, 'text_pool.jsonc')


@functools.cache
def offsets() -> tuple[int, ...]:
    return struct.unpack(f"<{COUNT}I", rom.read(TABLE, 4 * COUNT))


def rom_text(off: int) -> str:
    data = rom.read(BASE + off, 0x1000)
    return textcodec.decode(data[:data.index(b'\0')])


def includes() -> dict:
    """first id -> generated include file name."""
    return {int(k): v for k, v in jsonc.load_jsonc(REGISTRY)['includes'].items()}


def include_labels(name: str) -> list[str]:
    """Labels of a generated include, one per string, in order."""
    with open(paths.generated(name), encoding='utf-8') as f:
        return re.findall(r'^([A-Za-z_]\w*):', f.read(), re.M)
