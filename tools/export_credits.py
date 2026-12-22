#!/usr/bin/env python3
"""Extract the staff credits into src/data/credits.json (gitignored,
ROM-derived).

ROM (file offsets): 0x17F3880 is the opening block, a 0-terminated list
of string pointers; 0x17F3908, 0x17F39DC and 0x17F3A10 are the three
credit rolls, each a 0-terminated list of blocks.  JSON:
{"opening": block, "rolls": [[block, ...], ...]}, a block being a list of
lines.  A line is the text (a list of lines if it holds "#n"), "" for an
own empty string, or null for the shared empty string `blank_string`
the game uses as a spacer.  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, region_offsets, rom, strtab  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'credits.json')
OPENING = 0x17F3880
ROLLS = (0x17F3908, 0x17F39DC, 0x17F3A10)
BLANK = 0x17D7564          # shared empty string (label blank_string)


def _list(off: int) -> list[int]:
    region = rom.current_region()
    out = []
    while (w := struct.unpack('<I', rom.read_region(region, off, 4))[0]):
        out.append(w)
        off += 4
    return out


def _block(off: int) -> list:
    region = rom.current_region()
    blank = region_offsets.offsets_for(region).map_offset(BLANK)
    return [None if paths.off(p) == blank else strtab.split_lines(strtab.read_string(p, raw=True, glyphs=True))
            for p in _list(off)]


def extract() -> dict:
    region = rom.current_region()
    offs = region_offsets.offsets_for(region)
    return {'opening': _block(offs.map_offset(OPENING)),
            'rolls': [[_block(paths.off(b)) for b in _list(offs.map_offset(r))] for r in ROLLS]}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    with open(OUT, 'w', encoding='utf-8') as f:
        json.dump(extract(), f, ensure_ascii=False, indent=1)
        f.write('\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
