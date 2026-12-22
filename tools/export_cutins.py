#!/usr/bin/env python3
"""Extract the duel cut-ins (tools/gxda/cutins.py) into gitignored
src/png/cutins/: <character>.png (8bpp, both tile blocks side by side,
the character's palette), and <character>_<n>.sprites + .anim
(darkFunction Editor) for its two layouts (layout n draws block n, shown
16 tiles to the right for n = 1).  Existing outputs are never overwritten
unless --force is passed."""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import cutins, paths, pngio, rom, sprites  # noqa: E402

DIR = os.path.join(paths.PNG_DIR, 'cutins')
BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def main() -> int:
    force = '--force' in sys.argv
    os.makedirs(DIR, exist_ok=True)
    n = 0
    for c in cutins.load():
        base = os.path.join(DIR, c['stem'])
        if force or not (os.path.exists(base + '.png')):
            with open(base + '.bin', 'wb') as f:
                f.write(cutins.sheet([rom.read_region(rom.current_region(), t, cutins.BLOCK) for t in c['tiles']]))
            with open(base + '.gbapal', 'wb') as f:
                f.write(rom.read_region(rom.current_region(), c['pal'], cutins.PAL_SIZE))
            subprocess.run([BINTOPNG, base + '.bin', str(128 * cutins.BLOCKS), '8'], cwd=paths.ROOT, check=True)
            os.unlink(base + '.bin')
            os.unlink(base + '.gbapal')
            pngio.set_transparent(base + '.png', [0])   # OBJ color 0
            n += 1
        for k, off in enumerate(c['layouts']):
            lb = f'{base}_{k}'
            if not force and os.path.exists(lb + '.sprites') and os.path.exists(lb + '.anim'):
                continue
            lay = sprites.parse(off)
            assert sprites.pack(lay) == rom.read_region(rom.current_region(), off, lay.pop('size')), lb
            for ext, text in zip(('.sprites', '.anim'), sprites.to_darkfunction(
                    cutins.shift_cols(lay, 16 * k), c['stem'] + '.png', 128 * cutins.BLOCKS, 128,
                    f'{c["stem"]}_{k}.sprites')):
                with open(lb + ext, 'w') as f:
                    f.write(text)
            n += 1
    print(f'Extracted {n} cut-in images/layouts -> {DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
