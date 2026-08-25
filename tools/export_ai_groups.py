#!/usr/bin/env python3
"""
Extracts the AI card-group tables next to the story-deck data into
src/data/ai_groups.jsonc.

Each group is an ordered list of 8-byte records {u16 ordinal; u16 value;
u16 y; u16 z}.  Record order is authored (AI priority / handler order),
not sorted - do not reorder.  Groups whose records are plain pairs are
emitted as an associative array of password -> value (values that are
themselves valid ordinals are written as passcodes).  Groups with extra
non-zero columns or non-card rows keep full record arrays instead.
"""

import json
import os
import struct

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROM_PATH = os.path.join(BASE, 'original.gba')
CARD_JSON = os.path.join(BASE, 'src', 'data', 'card.json')
OUT_DIR = os.path.join(BASE, 'src', 'data', 'ai_groups')

# name -> (rom offset of first record, end offset, note)
GROUPS = {
    'dragon_cannon_materials': (0x17DFF1C, 0x17DFF3C,
        'fusion products -> material list (v/y/z are the material '
        'passcode slots; trailing zeros unused). XYZ lists all three '
        'X/Y/Z heads - strong evidence this is THE fusion-material '
        'table; consumer verifies presence of these cards'),
    'magnet_pair': (0x17DFF3C, 0x17DFF44,
        'Alpha -> Beta magnet pair'),
    'flip_pairs_a': (0x17E144E, 0x17E1454,
        'Sinister Serpent -> Cockroach Knight'),
    'recovery_deck_a': (0x17E1454, 0x17E14CA,
        'heal/recovery cards'),
    'recovery_deck_b': (0x17E14CA, 0x17E153A,
        'heal/recovery cards (variant)'),
    'flip_pairs_b': (0x17E153A, 0x17E1540,
        'Man-Eater Bug -> Penguin Soldier'),
    'machine_checks': (0x17E1540, 0x17E154C,
        'machine cards incl. non-card rows (ordinal 0)'),
    'trap_responses': (0x17E156C, 0x17E15D8,
        'trap -> card it responds to'),
    'trap_responses_b': (0x17E15D8, 0x17E15F0,
        'trap/negate responses (continuation)'),
}
# Not exported here:
#   0x17DFF44..0x17DFFA4: bank of special-card lookup tables
#   ({ordinal, u8, u8, pad}); consumers scan fixed sub-ranges (the first
#   table is limited to its first 12 entries) and read per-entry byte
#   parameters.  See RE/research/decks.md.


def main():
    with open(CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    pc_of_ord = {c['ordinal']: c['passcode'] for c in cards}
    ordinals = set(pc_of_ord)

    rom = open(ROM_PATH, 'rb').read()
    out = {}
    for name, (s, e, note) in GROUPS.items():
        recs = []
        clean = True
        for o in range(s, e, 8):
            h0, v, y, z = struct.unpack_from('<4H', rom, o)
            if h0 not in ordinals and h0 != 0:
                clean = False
            recs.append((h0, v, y, z))
        if all(y == 0 and z == 0 for _, _, y, z in recs) and clean:
            table = {}
            for h0, v, _, _ in recs:
                key = pc_of_ord.get(h0, f'ORD:{h0}')
                val = pc_of_ord.get(v, v)
                table[key] = val
            out[name] = table
        else:
            out[name] = {
                '//': note,
                'records': [
                    {'card': pc_of_ord.get(h0, f'ORD:{h0}') if h0 else None,
                     'v': v, 'y': y, 'z': z}
                    for h0, v, y, z in recs
                ],
            }

    os.makedirs(OUT_DIR, exist_ok=True)
    for name, data in out.items():
        note = GROUPS[name][2]
        header = '\n'.join([
            f'// AI card group "{name}" from original.gba',
            f'// (tools/export_ai_groups.py).  rom {GROUPS[name][0]:07X}..'
            f'{GROUPS[name][1]:07X}.',
            f'// {note}',
            '// Record order is AUTHORED (AI priority) - preserve it.',
        ])
        body = json.dumps(data, indent=1, ensure_ascii=False)
        with open(os.path.join(OUT_DIR, f'{name}.jsonc'), 'w',
                  encoding='utf-8') as f:
            f.write(header + '\n' + body + '\n')
    print(f'Wrote {len(out)} group files under {OUT_DIR}')


if __name__ == '__main__':
    main()
