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
    nm_of = {c['ordinal']: c['name'] for c in cards}

    rom = open(ROM_PATH, 'rb').read()
    out = {}
    skipped_notes = {}
    for name, (s, e, note) in GROUPS.items():
        recs = []
        skipped_noncard = 0
        for o in range(s, e, 8):
            h0, v, y, z = struct.unpack_from('<4H', rom, o)
            if h0 == 0:
                skipped_noncard += 1
                continue
            recs.append((h0, v, y, z))
        if skipped_noncard:
            skipped_notes[f'//{name}'] = (
                f'{skipped_noncard} non-card rows (ordinal 0) skipped')

        def conv(v):
            if v == 0:
                return None
            return pc_of_ord.get(v, f'ORD:{v}')

        ordinals = ordinals  # noqa: kept for clarity

        if any(y or z for _, _, y, z in recs):
            # multi-value: password -> [values]; zero columns omitted
            # (trailing zeros are inferred as "absent")
            table = {conv(h0): [x for x in (conv(v), conv(y), conv(z))
                                if x is not None]
                     for h0, v, y, z in recs}
        else:
            table = {conv(h0): conv(v) for h0, v, _, _ in recs}
        out[name] = table

    out.update(skipped_notes)
    os.makedirs(OUT_DIR, exist_ok=True)

    def dump_entry(k, v, last):
        comma = '' if last else ','
        if k.startswith('//'):
            return f'  {json.dumps(k)}: {json.dumps(v)}{comma}'
        knm = nm_of.get(int(k[4:]) if k.startswith('ORD:') else
                        next(c['ordinal'] for c in cards
                             if c['passcode'] == k), '?')
        if isinstance(v, list):
            vn = ', '.join(nm_of.get(int(x[4:]) if x.startswith('ORD:')
                                     else next(c['ordinal'] for c in cards
                                               if c['passcode'] == x), '?')
                           for x in v if isinstance(x, str))
            return f'  {json.dumps(k)}: {json.dumps(v)}{comma}  // {knm} -> {vn}'
        vn = nm_of.get(int(v[4:]) if v.startswith('ORD:') else v, '') \
            if isinstance(v, str) and not v.startswith('ORD:') else ''
        tail = f'  // {knm}' + (f' -> {vn}' if vn else '')
        return f'  {json.dumps(k)}: {json.dumps(v)}{comma}{tail}'

    for name, data in out.items():
        note = GROUPS[name][2] if name in GROUPS else ''
        header = '\n'.join([
            f'// AI card group "{name}" from original.gba',
            f'// (tools/export_ai_groups.py).  rom {GROUPS[name][0]:07X}..'
            f'{GROUPS[name][1]:07X}.',
            f'// {note}',
            '// Record order is AUTHORED (AI priority) - preserve it.',
        ])
        keys = list(data)
        body_lines = [dump_entry(k, data[k], i == len(keys) - 1)
                      for i, k in enumerate(keys)]
        body = '{\n' + '\n'.join(body_lines) + '\n}'
        with open(os.path.join(OUT_DIR, f'{name}.jsonc'), 'w',
                  encoding='utf-8') as f:
            f.write(header + '\n' + body + '\n')
    print(f'Wrote {len(out)} group files under {OUT_DIR}')


if __name__ == '__main__':
    main()
