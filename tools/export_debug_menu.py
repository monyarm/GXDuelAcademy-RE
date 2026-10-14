#!/usr/bin/env python3
"""Extract the Japanese debug duel menu into src/data/debug_menu.json
(gitignored, ROM-derived).

ROM (file offsets): 0x17F468C duelist-name table, then the duel-category
table (pointers into the japanese_duelists pool, whose strings run in
reverse table order); 0x17F4738 story-duel records, 516 bytes each:
u16 id (consecutive, so only the first is stored) + Shift-JIS title
padded with zeros.  Record count = up to the next code-referenced data at
0x17FD654.  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom, strtab, textcodec  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'debug_menu.json')
NAMES = 0x17F468C
CATEGORIES = 0x17F471C
DUELS, DUELS_END, RECORD = 0x17F4738, 0x17FD654, 0x204


def extract() -> dict:
    names = strtab.read_table(NAMES, (CATEGORIES - NAMES) // 4)
    categories = strtab.read_table(CATEGORIES, (DUELS - CATEGORIES) // 4)
    ids, titles = [], []
    for off in range(DUELS, DUELS_END, RECORD):
        rec = rom.read(off, RECORD)
        ids.append(struct.unpack_from('<H', rec)[0])
        text = rec[2:rec.index(b'\0', 2)]
        assert not any(rec[2 + len(text):]), hex(off)
        titles.append(textcodec.decode(text))
    assert ids == list(range(ids[0], ids[0] + len(ids))), 'ids not consecutive'
    return {'duelists': names, 'categories': categories,
            'story_duels': {'first_id': ids[0], 'titles': titles}}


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
