#!/usr/bin/env python3
"""Extract the name-entry keyboards into src/data/keyboard.json
(committed source data, ROM-derived): {"jp": [page, ...], "en": page}, a page being
a string with one character per key.

ROM (file offsets): 0x1453978 the Japanese pages back to back, 0x1453C60
the English page; each page ends with 0xFFFF and a 0x0000 pad.  A page
whose keys are all ASCII stores one byte per key, any other page a u16
Shift-JIS code per key.  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'keyboard.json')
JP, EN = 0x1453978, 0x1453C60
END = b'\xff\xff\x00\x00'


def read_page(off: int) -> tuple[str, int]:
    """(keys, offset after the page)."""
    data = rom.read(off, 0x400)
    end = data.index(END)
    raw = data[:end]
    if any(b >= 0x80 for b in raw):   # u16 Shift-JIS codes, little-endian
        keys = ''.join(struct.pack('>H', c).decode('cp932')
                       for c in struct.unpack(f'<{end // 2}H', raw))
    else:
        keys = raw.decode('ascii')
    return keys, off + end + len(END)


def extract() -> dict:
    pages, off = [], JP
    while off < EN:
        keys, off = read_page(off)
        pages.append(keys)
    assert off == EN
    return {'jp': pages, 'en': read_page(EN)[0]}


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
