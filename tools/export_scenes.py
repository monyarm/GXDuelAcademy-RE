#!/usr/bin/env python3
"""Extract the tiled scenes listed in src/data/scenes.jsonc (gitignored):

  src/png/scenes/<name>.png  + .json    single scene
  src/png/scenes/<name>/fNN.png + .json animation frames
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

DIR = os.path.join(paths.PNG_DIR, 'scenes')


def pack(pal, tiles, pairs) -> bytes:
    def counted(n):
        return struct.pack('<4H', n, n, n, n)
    return (counted(len(pal)) + struct.pack(f'<{len(pal)}H', *pal)
            + counted(len(tiles) // 32) + tiles
            + counted(len(pairs)) + b''.join(struct.pack('<2H', *p) for p in pairs))


def main() -> int:
    force = '--force' in sys.argv
    n = 0
    for e in scenes.entries():
        for off, stem in zip(e['frames'], scenes.frame_files(e)):
            base = os.path.join(DIR, stem)
            if not force and os.path.exists(base + '.png') and os.path.exists(base + '.json'):
                continue
            os.makedirs(os.path.dirname(base), exist_ok=True)
            s = scenes.parse(off)
            side = scenes.export(s, base + '.png')
            with open(base + '.json', 'w') as f:
                json.dump(side, f, separators=(',', ':'))
            assert pack(*scenes.rebuild(base + '.png', side)) == rom.read(off, s['size']), stem
            n += 1
    print(f'Extracted {n} scene images -> {DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
