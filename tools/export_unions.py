#!/usr/bin/env python3
"""
Extracts the Union equip-partner table from original.gba into
exports/unions.json.

Table (see RE/research/fusion_recipes.md §2): file offset 0x17DFE78,
12 records of {u16 union_monster; u16 equip_target1; u16 equip_target2;
u16 zero}.  target1 == target2 when the Union has only one legal target.

References are by passcode with the card name attached as a comment:
    {"passcode": "...", "_comment": "Card Name"}
Entries referencing master-database ordinals this game does not ship are
{"ordinal": N, "_comment": "not shipped"}.
"""

import json
import os
import struct

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROM_PATH = os.path.join(BASE, 'original.gba')
CARD_JSON = os.path.join(BASE, 'src', 'data', 'card.json')
OUT_PATH = os.path.join(BASE, 'src', 'data', 'unions.json')

TABLE_OFF = 0x17DFE78
TABLE_COUNT = 12


def main():
    with open(CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    ord_to_card = {c['ordinal']: c for c in cards}

    def ref(ordinal):
        c = ord_to_card.get(ordinal)
        if c is None:
            return {'ordinal': ordinal,
                    '_comment': 'not shipped in GX Duel Academy'}
        return {'passcode': c['passcode'], '_comment': c['name']}

    with open(ROM_PATH, 'rb') as f:
        rom = f.read()

    records = []
    off = TABLE_OFF
    for _ in range(TABLE_COUNT):
        union, t1, t2, zero = struct.unpack_from('<4H', rom, off)
        assert zero == 0, hex(off)
        records.append({
            'union_monster': ref(union),
            'equips_onto': [ref(t) for t in sorted({t1, t2})],
        })
        off += 8

    data = {
        '_note': ('Extracted from original.gba by tools/export_unions.py. '
                  'Union monsters equip onto the listed targets. Entries '
                  'with "ordinal" reference master-database ordinals that '
                  'GX Duel Academy does not ship.'),
        'file_offset': hex(TABLE_OFF),
        'count': len(records),
        'records': records,
    }

    os.makedirs(os.path.dirname(OUT_PATH), exist_ok=True)
    with open(OUT_PATH, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
        f.write('\n')
    print(f'Wrote {OUT_PATH} ({len(records)} records)')


if __name__ == '__main__':
    main()
