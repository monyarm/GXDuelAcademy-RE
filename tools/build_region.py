#!/usr/bin/env python3
"""Finalize a linked region ROM: write the region cartridge header with gbafix
and pad/truncate to the target region ROM's exact size.  Region-specific data
and code are compiled into the linked image already; this script only handles
the header fields and size, which gbafix cannot fully produce without the
target header spec.
"""

import argparse
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import jsonc, paths  # noqa: E402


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
    os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
    with open(args.out, 'wb') as f:
        f.write(data)

    flags = [
        args.gbafix,
        args.out,
        '-t' + cfg['title'],
        '-c' + cfg['game_code'],
        '-m' + cfg['maker'],
        '-r' + str(cfg['revision']),
    ]
    subprocess.run(flags, check=True)

    target_size = os.path.getsize(args.rom)
    with open(args.out, 'r+b') as f:
        f.truncate(target_size)
    return 0


if __name__ == '__main__':
    sys.exit(main())
