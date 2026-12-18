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
    force = '--force' in sys.argv
    n = 0
    for e in scenes.entries():
        base = os.path.join(paths.PNG_DIR, e['stem'])
        if not force and os.path.exists(base + '.png') and os.path.exists(base + '.json'):
            continue
        os.makedirs(os.path.dirname(base), exist_ok=True)
        frames = [scenes.parse(off, e['bpp']) for off in e['frames']]
        if e['table'] is None:
            side = scenes.export(frames[0], base + '.png')
            built = [scenes.rebuild(base + '.png', side)]
        else:
            side = scenes.export_sheet(frames, base + '.png')
            built = scenes.rebuild_sheet(base + '.png', side)
        with open(base + '.json', 'w') as f:
            json.dump(side, f, separators=(',', ':'))
        for off, s, b in zip(e['frames'], frames, built):
            assert pack(*b, e['bpp']) == rom.read(off, s['size']), e['stem']
        n += 1
    print(f'Extracted {n} scene images')
    return 0


if __name__ == '__main__':
    sys.exit(main())
