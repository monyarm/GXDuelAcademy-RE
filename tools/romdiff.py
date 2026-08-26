#!/usr/bin/env python3
"""Byte-compare two ROMs (acceptance check: rebuilt vs original).

Prints "Perfect match!" and exits 0 on identity. On mismatch, groups
differing bytes into contiguous regions and prints the first few with
file offsets plus GBA bus addresses (ROM base 0x08000000), exiting 1.
"""

import sys

ROM_BASE = 0x08000000
MAX_REGIONS = 32
CONTEXT = 8  # differing bytes shown per region before elision


def differing_regions(a: bytes, b: bytes):
    n = min(len(a), len(b))
    i = 0
    while i < n:
        if a[i] != b[i]:
            start = i
            while i < n and a[i] != b[i]:
                i += 1
            yield start, i
        else:
            i += 1
    if len(a) != len(b):
        yield n, max(len(a), len(b))


def main() -> int:
    if len(sys.argv) != 3:
        print(__doc__, file=sys.stderr)
        return 2
    with open(sys.argv[1], 'rb') as f:
        orig = f.read()
    with open(sys.argv[2], 'rb') as f:
        rebuilt = f.read()

    if orig == rebuilt:
        print('Perfect match!')
        return 0

    print(f'Differences found ({len(orig)} vs {len(rebuilt)} bytes):')
    shown = 0
    total = 0
    for start, end in differing_regions(orig, rebuilt):
        total += end - start
        if shown >= MAX_REGIONS:
            continue
        shown += 1
        head = CONTEXT if end - start > CONTEXT else end - start
        orig_hex = ' '.join(f'{b:02X}' for b in orig[start:start + head])
        reb_hex = ' '.join(f'{b:02X}' for b in rebuilt[start:start + head])
        ell = '...' if end - start > head else ''
        print(f'  file {start:08X}..{end - 1:08X} '
              f'(bus {ROM_BASE + start:08X}) len {end - start}: '
              f'orig {orig_hex}{ell}  rebuilt {reb_hex}{ell}')
    if shown < MAX_REGIONS or total == 0:
        pass
    else:
        print(f'  ... more regions elided after {shown}')
    print(f'Total differing bytes: {total}')
    return 1


if __name__ == '__main__':
    sys.exit(main())
