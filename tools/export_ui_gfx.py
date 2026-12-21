#!/usr/bin/env python3
"""Extract the tile sheets of src/data/ui_gfx.jsonc into gitignored
src/png/<dir>/: one 8bpp <asset>.png per sheet, drawn once per palette with
the copies stacked vertically (copy i in colors 16i..16i+15), plus
<asset>.sprites + .anim (darkFunction Editor) for a sheet with a sprite
layout (<asset>/sheet.png + <asset>/<n>.sprites/.anim for a table group).
Existing outputs are never overwritten unless --force is passed."""

import fnmatch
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


def blank_unused(path: str, d: dict) -> None:
    """Clear each tile from the copies whose palette no layout draws it with."""
    im, n = pngio.Image(path), len(d['pal_labels'])
    use, h = ui_gfx.layout_palettes(d), im.h // n
    px = bytearray(b''.join(bytes(im.value(x, y)[0] for x in range(im.w)) for y in range(im.h)))
    for i in range(n):
        for ty in range(h // 8):
            for tx in range(im.w // 8):
                pals = use.get((tx, ty))
                if i in pals if pals else i == 0:
                    continue
                for y in range(8):
                    row = (i * h + ty * 8 + y) * im.w + tx * 8
                    px[row:row + 8] = bytes([16 * i]) * 8
    # drop trailing copies that draw nothing; their palettes stay in the PNG
    # palette and the build pads the image back (tools/pngpad.py)
    while n > 1 and not any(v & 15 for v in px[(n - 1) * h * im.w:n * h * im.w]):
        n -= 1
    pngio.write_indexed(path, im.w, n * h, bytes(px[:n * h * im.w]), im.palette,
                        high_bits=im.high_bits)


def blank_by_rects(path: str, d: dict) -> None:
    """Clear, in each copy whose palette palette_tiles lists, every tile
    outside its rectangles."""
    im, n = pngio.Image(path), len(d['pal_labels'])
    h = im.h // n
    px = bytearray(b''.join(bytes(im.value(x, y)[0] for x in range(im.w)) for y in range(im.h)))
    names = [lab.rsplit('_pal_', 1)[-1] for lab in d['pal_labels']]
    for i, name in enumerate(names):
        rects = [r for pat, rs in d['palette_tiles'].items() if fnmatch.fnmatch(name, pat) for r in rs]
        if not rects:
            continue
        keep = {(x, y) for rx, ry, rw, rh in rects for x in range(rx, rx + rw) for y in range(ry, ry + rh)}
        for ty in range(h // 8):
            for tx in range(im.w // 8):
                if (tx, ty) not in keep:
                    for y in range(8):
                        row = (i * h + ty * 8 + y) * im.w + tx * 8
                        px[row:row + 8] = bytes([16 * i]) * 8
    pngio.write_indexed(path, im.w, im.h, bytes(px), im.palette,
                        high_bits=im.high_bits)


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
            f.write(b''.join(rom.read(a, 32) for a in d['pal_at']))
        # Give bintopng absolute paths so it can run from the repo root.
        subprocess.run([BINTOPNG, base + '.bin', str(8 * d['width'] * len(d['tiles'])), '8'],
                       cwd=paths.ROOT, check=True, stdout=subprocess.DEVNULL)
        os.unlink(base + '.bin')
        os.unlink(base + '.gbapal')
        if d['draw_by_layout']:
            blank_unused(base + '.png', d)
        if d['palette_tiles']:
            blank_by_rects(base + '.png', d)
        pngio.set_transparent(base + '.png', range(0, 16 * len(d['pal_labels']), 16))   # color 0 per palette
        if d['trim']:
            pngio.resize_indexed(base + '.png', base + '.png', pngio.trim_box(base + '.png')[0],
                                 ui_gfx.full_size(d['image'])[1])
        n += 1
    print(f'Extracted {n} ui sheets/layouts')
    return 0


if __name__ == '__main__':
    sys.exit(main())
