#!/usr/bin/env python3
"""Regenerate the ROM tail padding (MSVC rand() stream seeded with 1).

Konami's mastering tool fills unused ROM with MSVC rand() output seeded
with 1, starting right after the last data byte; the same stream appears
in other Yu-Gi-Oh! GBA titles.  The US ROM fills from file offset
0x17FD8D0 to 0x2000000; a region entry in src/data/regions.jsonc may
override the filler length (JP tail is a shorter prefix of the stream).

The filler length is derived from the target ROM's size and the region's
layout manifest (it fills the ROM from the filler object to the ROM end).

Usage: gen_filler.py OUT.bin [--region REGION]
"""

import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, region_offsets, rom  # noqa: E402

START, END = 0x17FD8D0, 0x2000000


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('out')
    parser.add_argument('--region')
    args = parser.parse_args()

    region = args.region or rom.current_region()
    rom_path = rom.rom_path(region)
    target_size = os.path.getsize(rom_path) if os.path.exists(rom_path) else END
    start_off = region_offsets.offsets_for(region).map_offset(START)
    length = target_size - start_off
    assert length > 0, (region, hex(start_off), target_size)

    s = 1
    out = bytearray(length)
    for i in range(length):
        s = (s * 214013 + 2531011) & 0xFFFFFFFF
        out[i] = (s >> 16) & 0xFF
    with open(args.out, 'wb') as f:
        f.write(out)


if __name__ == '__main__':
    main()
