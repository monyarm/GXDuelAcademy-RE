#!/usr/bin/env python3
"""Extract map location thumbnails from original.gba into
src/png/locations/ (gitignored): one 96x64 PNG per location id and
time-of-day variant plus a .bitcorr mask (MSB of every palette byte,
replayed by tools/pngtobin after a PNG round-trip).  All outputs are
ROM-derived; nothing is authored.

ROM layout (see RE/research/location_thumbnails.md; bus addresses are
+0x08000000):
  0x09772E14  root table, 6 words -> 6 x 26-entry pointer tables
              (bitmaps morning/afternoon/night, then palettes)
  bitmap ptr -> 4-byte header + 6144 bytes (96x64 8bpp tiled)
  palette ptr -> 128 bytes (64 colors, BGR555)

Ids 0..25 map to src/data/locations.csv in array order; variants are
morning/afternoon/night.  Files are named <slug>_<period>.png.

The PNGs are the stored artifact; assembler-ready raw bins (.8bpp +
.gbapal) are derived at build time by tools/pngtobin and land next to
the PNGs (gitignored).  Existing outputs are never overwritten unless
--force is passed.  With --verify, re-renders into a scratch directory
and compares byte-for-byte against src/png/locations/.
"""

import csv
import os
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom  # noqa: E402

NUM_LOCATIONS = 26
PERIODS = ('morning', 'afternoon', 'night')
ROOT = 0x1772E14           # file offset (bus - 0x08000000)
BMP_SIZE = 6144            # 96x64, 8bpp tiled
BMP_HEADER = 4
PAL_SIZE = 128             # 64 colors x BGR555
WIDTH = 96
BPP = '8'
LOCATIONS_CSV = os.path.join(paths.DATA_DIR, 'locations.csv')

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def _loc_dir():
    return os.path.join(paths.PNG_DIR, 'locations')


def _slugs() -> list:
    with open(LOCATIONS_CSV, encoding='utf-8') as f:
        rows = list(csv.DictReader(f))
    assert len(rows) == NUM_LOCATIONS, len(rows)
    slugs = [r['slug'] for r in rows]
    assert len(set(slugs)) == len(slugs), 'location slugs are not unique'
    return slugs


def _tables() -> tuple[list, list]:
    """Return (bmp_ptrs, pal_ptrs): 3 x 26 file-offset lists each."""
    root = struct.unpack('<6I', rom.read(ROOT, 24))
    bmp_tbl, pal_tbl = [], []
    for half, out in ((root[0:3], bmp_tbl), (root[3:6], pal_tbl)):
        for table_addr in half:
            off = table_addr - paths.ROM_BASE
            ptrs = struct.unpack('<26I', rom.read(off, 4 * NUM_LOCATIONS))
            out.append([p - paths.ROM_BASE for p in ptrs])
    return bmp_tbl, pal_tbl


def _render(name: str, bmp_off: int, pal_off: int, out_dir: str) -> None:
    pal = rom.read(pal_off, PAL_SIZE)
    bmp = rom.read(bmp_off + BMP_HEADER, BMP_SIZE)
    bin_path = os.path.join(out_dir, f'{name}.bin')
    pal_path = os.path.join(out_dir, f'{name}.gbapal')
    with open(bin_path, 'wb') as f:
        f.write(bmp)
    with open(pal_path, 'wb') as f:
        f.write(pal)
    # bintopng shells out to ./tools/gencorrection.py, so it must run
    # from the repo root; give it absolute paths.
    subprocess.run([BINTOPNG, bin_path, str(WIDTH), BPP], cwd=paths.ROOT,
                   check=True)
    os.unlink(bin_path)
    os.unlink(pal_path)


def _assets(name: str, out_dir: str) -> tuple[str, str]:
    return (os.path.join(out_dir, f'{name}.png'),
            os.path.join(out_dir, f'{name}.bitcorr'))


def _names(slugs: list) -> list:
    return [f'{slug}_{period}'
            for slug in slugs for period in PERIODS]


def extract(out_dir: str | None = None, force: bool = False) -> None:
    slugs = _slugs()
    out_dir = out_dir or _loc_dir()
    os.makedirs(out_dir, exist_ok=True)
    bmp_tbl, pal_tbl = _tables()
    for i, slug in enumerate(slugs):
        for v, period in enumerate(PERIODS):
            name = f'{slug}_{period}'
            png, corr = _assets(name, out_dir)
            if not force and os.path.exists(png) and os.path.exists(corr):
                continue
            _render(name, bmp_tbl[v][i], pal_tbl[v][i], out_dir)


def verify() -> int:
    """Re-render every thumbnail into a scratch dir; compare byte-for-byte."""
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_locations')
    if os.path.exists(scratch):
        for name in os.listdir(scratch):
            os.unlink(os.path.join(scratch, name))
    extract(scratch, force=True)

    bad = []
    names = _names(_slugs())
    for name in names:
        for path in _assets(name, _loc_dir()):
            base = os.path.basename(path)
            fresh = os.path.join(scratch, base)
            if not os.path.exists(path):
                bad.append(f'{base}: missing')
            elif open(path, 'rb').read() != open(fresh, 'rb').read():
                bad.append(f'{base}: differs')
    if bad:
        print('\n'.join(bad))
        return 1
    print(f'verified: all {len(names)} location png/bitcorr pairs match ROM')
    return 0


def main() -> int:
    args = [a for a in sys.argv[1:] if a.startswith('--')]

    if '--verify' in args:
        return verify()

    extract(force='--force' in args)
    print(f'Extracted {len(PERIODS) * NUM_LOCATIONS} location png/bitcorr '
          f'pairs -> {_loc_dir()}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
