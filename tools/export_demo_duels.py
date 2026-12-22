#!/usr/bin/env python3
"""Extract the two scripted tutorial duels into src/data/demo_duels.json
(gitignored, ROM-derived).

ROM (file 0x17D80C0..0x17D8364), per duel:
  setup    8-byte records placed by F_08007F58: {u16 card ordinal, u16 bits
           (bit 0 side, bits 1-7 location = F_08007F58 jump-table case,
           bits 8-15 slot), u8 mode (bit 0 picks the 32/30 F_0800E178
           variant), 3 zero bytes}
  lines    12-byte AnnounceMove records: {u8 speaker (character id), u8
           expression, u16 0, text (system_string.S pool), u16 card, u16
           card} (cards fill #M1/#M2)
power_bond: setup 0x17D80C0 (_F_08006EC4), lines 0x17D8138 (_F_08006F44).
cyber_end: setup 0x17D81B0 (_F_08007484) and setup_2 0x17D8238
(_F_080079F4), lines 0x17D82C8 (_F_08007A08).
Counts are the distances between the tables.  Never overwrites unless
--force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom, strtab  # noqa: E402
from gxda.events import enums  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'demo_duels.json')
START = 0x17D80C0
# (duel, table, kind, file offset) in ROM order; each table ends where the next starts
TABLES = [('power_bond', 'setup', 'setup', 0x17D80C0), ('power_bond', 'lines', 'lines', 0x17D8138),
          ('cyber_end', 'setup', 'setup', 0x17D81B0), ('cyber_end', 'setup_2', 'setup', 0x17D8238),
          ('cyber_end', 'lines', 'lines', 0x17D82C8)]
END = 0x17D8364
SIZE = {'setup': 8, 'lines': 12}


def extract() -> dict:
    en = enums()
    card, who = en['card_ordinal'][0], en['character'][0]
    out = {}
    ends = [t[3] for t in TABLES[1:]] + [END]
    for (duel, table, kind, off), end in zip(TABLES, ends):
        rows = []
        for a in range(off, end, SIZE[kind]):
            if kind == 'setup':
                c, bits, mode, z = struct.unpack('<HHB3s', rom.read(a, 8))
                assert z == bytes(3)
                rows.append({'card': card[c], 'side': bits & 1, 'location': bits >> 1 & 0x7F,
                             'slot': bits >> 8, 'mode': mode})
            else:
                sp, ex, z, p, c1, c2 = struct.unpack('<BBHIHH', rom.read(a, 12))
                assert z == 0
                r = {'speaker': who[sp], 'text': strtab.split_lines(strtab.read_string(p, raw=True, glyphs=True))}
                if ex:
                    r['expression'] = ex
                if c1 or c2:
                    r['cards'] = [card[c] for c in (c1, c2)[:2 if c2 else 1]]
                rows.append(r)
        out.setdefault(duel, {})[table] = rows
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
