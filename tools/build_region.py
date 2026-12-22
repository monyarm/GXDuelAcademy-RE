#!/usr/bin/env python3
"""Finalize a linked region ROM: pad it to the size of the target ROM and write
the region's cartridge header with gbafix.

The padding is MSVC rand() output seeded with 1, starting right after the last
data byte, as Konami's mastering tool wrote it (other Yu-Gi-Oh! GBA titles have
the same stream), so added data only shortens it.
"""

import argparse
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import jsonc, paths  # noqa: E402


def padding(length: int) -> bytes:
    s, out = 1, bytearray(length)
    for i in range(length):
        s = (s * 214013 + 2531011) & 0xFFFFFFFF
        out[i] = (s >> 16) & 0xFF
    return bytes(out)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('region')
    parser.add_argument('base')
    parser.add_argument('out')
    parser.add_argument('--rom', required=True, help='target region input ROM (for size)')
    parser.add_argument('--config', default=os.path.join(paths.DATA_DIR, 'regions.jsonc'))
    parser.add_argument('--gbafix', default=os.path.join(paths.ROOT, 'tools', 'gba-tools', 'gbafix'))
    args = parser.parse_args()

    regions = jsonc.load_jsonc(args.config)
    if args.region not in regions:
        print(f'unknown region {args.region!r}; known: {", ".join(regions)}', file=sys.stderr)
        return 2
    cfg = regions[args.region]

    if not os.path.exists(args.rom):
        print(f'region ROM not found: {args.rom}', file=sys.stderr)
        return 2
    if not os.path.exists(args.gbafix):
        print(f'gbafix not found: {args.gbafix}', file=sys.stderr)
        return 2

    data = open(args.base, 'rb').read()
    size = os.path.getsize(args.rom)
    assert len(data) <= size, f'{args.base}: {len(data)} bytes do not fit the {size} of {args.rom}'
    os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
    with open(args.out, 'wb') as f:
        f.write(data + padding(size - len(data)))

    flags = [
        args.gbafix,
        args.out,
        '-t' + cfg['title'],
        '-c' + cfg['game_code'],
        '-m' + cfg['maker'],
        '-r' + str(cfg['revision']),
    ]
    subprocess.run(flags, check=True)
    assert os.path.getsize(args.out) == size, f'{args.out}: gbafix changed the size'
    return 0


if __name__ == '__main__':
    sys.exit(main())
