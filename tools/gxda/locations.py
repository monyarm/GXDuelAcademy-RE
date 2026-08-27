"""locations.csv access + ROM layout of the map location thumbnails.

Layout (see RE/research/location_thumbnails.md; file offsets):
  0x1772E14  root table, 6 words -> 6 x 26-entry pointer tables
             (bitmaps morning/afternoon/night, then palettes)
  bitmap ptr -> 4-byte size header (0x1800) + 6144 bytes 96x64 8bpp
  palette ptr -> 128 bytes, 64-color BGR555
  blob region ends at 0x17D54A0
"""

import csv
import os
import struct

from gxda import paths, rom

NUM_LOCATIONS = 26
PERIODS = ('morning', 'afternoon', 'night')
ROOT = 0x1772E14
BLOB_END = 0x17D54A0
BMP_SIZE = 6144
BMP_HEADER = 4
PAL_SIZE = 128
LOCATIONS_CSV = os.path.join(paths.DATA_DIR, 'locations.csv')


def slugs() -> list:
    with open(LOCATIONS_CSV, encoding='utf-8') as f:
        rows = list(csv.DictReader(f))
    assert len(rows) == NUM_LOCATIONS, len(rows)
    out = [r['slug'] for r in rows]
    assert len(set(out)) == len(out), 'location slugs are not unique'
    return out


def tables() -> tuple[list, list]:
    """(bmp_ptrs, pal_ptrs): per period, 26 file-offset blob addresses."""
    root = struct.unpack('<6I', rom.read(ROOT, 24))
    out = []
    for half in (root[0:3], root[3:6]):
        per = []
        for table_addr in half:
            ptrs = struct.unpack('<26I', rom.read(table_addr - paths.ROM_BASE,
                                                  4 * NUM_LOCATIONS))
            per.append([p - paths.ROM_BASE for p in ptrs])
        out.append(per)
    return out[0], out[1]


def art_names() -> list:
    """<slug>_<period> for all 78 art assets, csv order then period."""
    return [f'{slug}_{period}' for slug in slugs() for period in PERIODS]
