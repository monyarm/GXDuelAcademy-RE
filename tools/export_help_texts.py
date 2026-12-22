#!/usr/bin/env python3
"""Extract the tutorial/help messages into src/data/help_texts.json
(gitignored, ROM-derived): {"<id>": text} in id order (text with "#n" is a
list of lines).

ROM: file 0x17EFB0C, {u32 id, u32 offset} records sorted by id (binary
searched by _F_080BA2C4), offsets into the string pool at 0x147D2AA
(label help_texts; one string per id, in id order, ends 0x147EBAE).
Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom, strtab, textcodec  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'help_texts.json')
TABLE, END, POOL = 0x17EFB0C, 0x17EFDBC, 0x147D2AA
POOL_JP = 0x14AF31C     # inside the JP system strings, whose sizes differ from US


def extract() -> dict:
    jp = rom.current_region() == 'jp'
    out = {}
    for i, o in struct.iter_unpack('<II', rom.read(TABLE, END - TABLE)):
        data = rom.read_raw((POOL_JP if jp else POOL) + o, 0x400)
        text = data[:data.index(b'\0')]
        out[str(i)] = strtab.split_lines(textcodec.decode_glyphs(text) if jp else textcodec.decode(text))
    return out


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
