#!/usr/bin/env python3
"""Extract the multi-palette tile sheets of src/data/ui_gfx.jsonc into
src/png/ui/<asset>/<palette>.png + .bitcorr (gitignored), one PNG per
palette, all drawing the same tiles.  Existing outputs are never
overwritten unless --force is passed."""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom, ui_gfx  # noqa: E402

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')
OUT = os.path.join(paths.PNG_DIR, 'ui')


def main() -> int:
    force = '--force' in sys.argv
    n = 0
    for asset, d in ui_gfx.load().items():
        os.makedirs(os.path.join(OUT, asset), exist_ok=True)
        tiles = rom.read(d['tiles'], d['size'])
        for i, pal_name in enumerate(d['names']):
            base = os.path.join(OUT, asset, pal_name)
            if not force and os.path.exists(base + '.png') and os.path.exists(base + '.bitcorr'):
                continue
            with open(base + '.bin', 'wb') as f:
                f.write(tiles)
            with open(base + '.gbapal', 'wb') as f:
                f.write(rom.read(d['palettes'] + 32 * i, 32))
            # bintopng shells out to tools/gencorrection.py: run from the root.
            subprocess.run([BINTOPNG, base + '.bin', str(8 * d['width']), '4'], cwd=paths.ROOT, check=True)
            os.unlink(base + '.bin')
            os.unlink(base + '.gbapal')
            n += 1
    print(f'Extracted {n} ui png/bitcorr pairs -> {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
