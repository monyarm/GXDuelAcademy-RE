#!/usr/bin/env python3
"""
Extracts the Union equip-partner table from original.gba into
src/data/unions.json (JSONC - JSON with // comments).

Table (see RE/research/fusion_recipes.md §2): file offset 0x17DFE78,
12 records of {u16 union_monster; u16 equip_target1; u16 equip_target2;
u16 zero}.  target1 == target2 when the Union has only one legal target.

The data is an associative array mapping the union monster's passcode to
the passcodes it can equip onto.  Master-database ordinals that this game
does not ship appear as "ORD:<n>" strings instead of passcodes.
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
    pc_to_name = {c['passcode']: c['name'] for c in cards}

    def ref(ordinal):
        c = ord_to_card_ref(ordinal)
        return f'ORD:{ordinal}' if c is None else c

    def ord_to_card_ref(ordinal):
        for c in cards:
            if c['ordinal'] == ordinal:
                return c['passcode']
        return None

    def entry_comment(key):
        if key.startswith('ORD:'):
            return f'{key[4:]} (not shipped in GX Duel Academy)'
        return pc_to_name[key]

    with open(ROM_PATH, 'rb') as f:
        rom = f.read()

    table = {}
    off = TABLE_OFF
    for _ in range(TABLE_COUNT):
        union, t1, t2, zero = struct.unpack_from('<4H', rom, off)
        assert zero == 0, hex(off)
        table[ref(union)] = sorted({ref(t1), ref(t2)})
        off += 8

    out = [
        '// Union equip-partner table, extracted from original.gba by',
        '// tools/export_unions.py (see RE/research/fusion_recipes.md).',
        '// Maps each Union monster to the monsters it can equip onto.',
        '// "ORD:<n>" = master-database ordinal not shipped in this game.',
        '{',
    ]
    entries = list(table.items())
    for i, (ukey, targets) in enumerate(entries):
        comma = ',' if i < len(entries) - 1 else ''
        out.append(f'  // {entry_comment(ukey)}')
        tgt_list = ', '.join(f'"{t}"' for t in targets)
        out.append(f'  "{ukey}": [{tgt_list}]{comma}')
    out.append('}')

    with open(OUT_PATH, 'w', encoding='utf-8') as f:
        f.write('\n'.join(out) + '\n')
    print(f'Wrote {OUT_PATH} ({len(table)} records)')


if __name__ == '__main__':
    main()
