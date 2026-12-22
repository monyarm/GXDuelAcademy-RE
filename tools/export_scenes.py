#!/usr/bin/env python3
"""Extract the tiled scenes placed by src/linker.ld and the data sources (gitignored):

  src/png/<dir>/<name>.png + .json    single scene, or an animation as a
                                      spritesheet (frames in a grid, each
                                      frame's palette in its own blocks)
The PNG is the composed screen (palette PNG, every bank's color 0
transparent); the JSON keeps the map pairs, off-screen tiles and palette
high bits.  Each export is checked to rebuild byte-exactly.  Existing
outputs are never overwritten unless --force is passed.
"""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom, scenes  # noqa: E402


def pack(pal, tiles, pairs, bpp=4) -> bytes:
    def counted(n):
        return struct.pack('<4H', n, n, n, n)
    return (counted(len(pal)) + struct.pack(f'<{len(pal)}H', *pal)
            + counted(len(tiles) // (8 * bpp)) + tiles
            + counted(len(pairs)) + b''.join(struct.pack('<2H', *p) for p in pairs))


def main() -> int:
    argv = sys.argv[1:]
    force = '--force' in argv
    region = argv[argv.index('--region') + 1] if '--region' in argv else None
    out_region = region
    region = region or rom.current_region()
    root = os.path.join(paths.PNG_DIR, 'regions', out_region) if out_region else paths.PNG_DIR
    base_region = rom.base_region()
    base_entries = {e['stem']: e for e in scenes.entries(base_region)} if out_region and out_region != base_region else {}
    n = 0
    for e in scenes.entries(region):
        base = os.path.join(root, e['stem'])
        if not force and os.path.exists(base + '.png') and os.path.exists(base + '.json'):
            continue
        frames = [scenes.parse(off, e['bpp'], region) for off in e['frames']]
        if base_entries:
            us = base_entries[e['stem']]
            us_frames = [scenes.parse(off, us['bpp'], base_region) for off in us['frames']]
            if len(frames) == len(us_frames) and all(
                    f['size'] == u['size'] and pack(f['pal'], b''.join(f['tiles']), f['pairs'], us['bpp'])
                    == pack(u['pal'], b''.join(u['tiles']), u['pairs'], us['bpp'])
                    for f, u in zip(frames, us_frames)):
                continue
        os.makedirs(os.path.dirname(base), exist_ok=True)
        if e['table'] is None:
            side = scenes.export(frames[0], base + '.png')
            built = [scenes.rebuild(base + '.png', side)]
        else:
            side = scenes.export_sheet(frames, base + '.png')
            built = scenes.rebuild_sheet(base + '.png', side)
        with open(base + '.json', 'w') as f:
            json.dump(side, f, separators=(',', ':'))
        for off, s, b in zip(e['frames'], frames, built):
            raw = rom.read_region(region, off, s['size'])
            assert pack(*b, e['bpp']) == raw, e['stem']
        n += 1
    print(f'Extracted {n} scene images')
    return 0


if __name__ == '__main__':
    sys.exit(main())
