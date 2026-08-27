#!/usr/bin/env python3
"""Find literal-pool references to ROM addresses.

Scans original.gba for 4-byte little-endian words equal to the given bus
addresses (0x08......) and reports every referencing site.  ARM/Thumb code
loads constants like asset table bases through literal pools, so each hit is
a candidate code reference useful for labelling generated data regions.

Usage: python3 tools/find_refs.py 0x081F24DC [0x08250780 ...]
       python3 tools/find_refs.py --known
"""

import argparse
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

# Asset table bases of interest (bus addresses); extend as regions are named.
KNOWN_TABLES = {
    'CardHiresPalettes': 0x087AA24C,
    'CardHiresBitmaps': 0x087CFACC,
    'DuelistArtRoot': 0x091F24DC,
    'DuelistPalRoot': 0x09250780,
    'PileArtRoot': 0x092515F4,
    'PackBitmapTable': 0x0947EBB0,
    'PackPaletteBase': 0x094C2274,
    'LocationThumbRoot': 0x09772E14,
    'SoundArchive': 0x081EE230,
}


def find_refs(rom, addr):
    """Return file offsets of words equal to addr."""
    pat = struct.pack('<I', addr)
    hits = []
    start = 0
    while True:
        i = rom.find(pat, start)
        if i < 0:
            return hits
        if i % 4 == 0:
            hits.append(i)
        start = i + 1


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('addresses', nargs='*', help='bus addresses (0x08......)')
    ap.add_argument('--known', action='store_true',
                    help='scan the built-in table address set')
    ap.add_argument('--labels', action='store_true',
                    help='emit GAS equates for addresses with references')
    args = ap.parse_args(argv)

    targets = dict(KNOWN_TABLES) if args.known else {}
    for a in args.addresses:
        targets[f'0x{int(a, 0):08X}'] = int(a, 0)

    with open(paths.ROM_PATH, 'rb') as fh:
        rom = fh.read()

    labels = []
    for name, addr in sorted(targets.items(), key=lambda kv: kv[1]):
        hits = find_refs(rom, addr)
        print(f'{name} (0x{addr:08X}): {len(hits)} reference(s)')
        for off in hits:
            print(f'  @ bus 0x{off + paths.ROM_BASE:08X} '
                  f'(file 0x{off:X})')
        if hits:
            labels.append((name, addr))
    if args.labels and labels:
        print('\nGAS equates:')
        for name, addr in labels:
            print(f'    .equ {name}, 0x{addr:08X}')


if __name__ == '__main__':
    main()
