#!/usr/bin/env python3
"""Extract the island map's area records into src/data/island_areas.json
(committed source data, ROM-derived): [{"area", "pin": [x, y], "entrance", "menu"}].

ROM: file 0x17D7A7C, 8 records {u16 x, u16 y, u32 entrance location, u32
pointer to the menu list, u32 menu length}, read by the map screen
(_F_080EB698, _F_080EB7C4, _F_080EBB70, _F_080EC1B4, _F_080ED460, ...); the
menu lists are u16 location ids at file 0x17D7A48, back to back in record
order, then a u16 0 pad.  Locations are named by src/data/locations.jsonc
(area key, then location names within that area).  Never overwrites unless
--force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import locations, paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'island_areas.json')
LISTS, RECORDS, RECORDS_END = 0x17D7A48, 0x17D7A7C, 0x17D7AFC
REC = struct.Struct('<HHIII')


def extract() -> list:
    rows = locations.load()
    out, a = [], LISTS
    for x, y, entrance, ptr, n in REC.iter_unpack(rom.read(RECORDS, RECORDS_END - RECORDS)):
        assert ptr - 0x08000000 == a, hex(ptr)
        ids = struct.unpack(f'<{n}H', rom.read(a, 2 * n))
        a += 2 * n
        area = rows[entrance]['area']
        assert all(rows[i]['area'] == area for i in ids), area
        out.append({'area': area, 'pin': [x, y], 'entrance': rows[entrance]['name'],
                    'menu': [rows[i]['name'] for i in ids]})
    assert a + 2 == RECORDS and rom.read(a, 2) == b'\0\0'
    return out


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    with open(OUT, 'w', encoding='utf-8') as f:
        json.dump(extract(), f, indent=1, ensure_ascii=False)
        f.write('\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
