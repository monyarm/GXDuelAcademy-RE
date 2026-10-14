#!/usr/bin/env python3
"""Extract the tile sheets of src/data/ui_gfx.jsonc into gitignored
src/png/<dir>/: one 8bpp <asset>.png per sheet, drawn once per palette with
the copies stacked vertically (copy i in colors 16i..16i+15), plus
<asset>.sprites + .anim (darkFunction Editor) for a sheet with a sprite
layout (<asset>/sheet.png + <asset>/<n>.sprites/.anim for a table group).
Existing outputs are never overwritten unless --force is passed."""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, pngio, rom, sprites, ui_gfx  # noqa: E402

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def write_layout(base: str, lay: dict, d: dict, rows: int = 0) -> None:
    image = os.path.relpath(os.path.join(paths.PNG_DIR, d['image'] + '.png'), os.path.dirname(base))
    w = 8 * d['width'] * len(d['tiles'])
    h = d['size'] // (4 * d['width']) * len(d['pal_labels'])
    os.makedirs(os.path.dirname(base), exist_ok=True)
    for ext, text in zip(('.sprites', '.anim'), sprites.to_darkfunction(
            ui_gfx.shift_rows(lay, rows), image, w, h, os.path.basename(base) + '.sprites')):
        with open(base + ext, 'w') as f:
            f.write(text)


def exists(base: str) -> bool:
    return os.path.exists(base + '.sprites') and os.path.exists(base + '.anim')


def main() -> int:
    force = '--force' in sys.argv
    n = 0
    for asset, d in ui_gfx.load().items():
        layouts = [(os.path.join(paths.PNG_DIR, d['dir'], asset), d['layout'], 0)] if d['layout'] is not None else []
        layouts += [(os.path.join(paths.PNG_DIR, d['dir'], asset, str(i)), g['layout'], g['row'])
                    for i, g in enumerate(d['group']['layouts'] if d['group'] else [], 1)]
        for base, off, rows in layouts:
            if force or not exists(base):
                lay = sprites.parse(off)
                assert sprites.pack(lay) == rom.read(off, lay.pop('size')), base
                write_layout(base, lay, d, rows)
                n += 1
        base = os.path.join(paths.PNG_DIR, d['image'])
        if not force and os.path.exists(base + '.png'):
            continue
        os.makedirs(os.path.dirname(base), exist_ok=True)
        tiles = ui_gfx.sheet(d, [rom.read(t, z) for t, z in zip(d['tiles'], d['sizes'])])
        with open(base + '.bin', 'wb') as f:
            f.write(ui_gfx.stack(tiles, len(d['pal_labels'])))
        with open(base + '.gbapal', 'wb') as f:
            f.write(rom.read(d['palettes'], 32 * len(d['pal_labels'])))
        # bintopng shells out to tools/gencorrection.py: run from the root.
        subprocess.run([BINTOPNG, base + '.bin', str(8 * d['width'] * len(d['tiles'])), '8'],
                       cwd=paths.ROOT, check=True, stdout=subprocess.DEVNULL)
        os.unlink(base + '.bin')
        os.unlink(base + '.gbapal')
        pngio.set_transparent(base + '.png', range(0, 16 * len(d['pal_labels']), 16))   # color 0 per palette
        if d['trim']:
            pngio.resize_indexed(base + '.png', base + '.png', pngio.trim_box(base + '.png')[0],
                                 ui_gfx.full_size(d['image'])[1])
        n += 1
    print(f'Extracted {n} ui sheets/layouts')
    return 0


if __name__ == '__main__':
    sys.exit(main())
