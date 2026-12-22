#!/usr/bin/env python3
"""Extract the character dialog sprites (tools/gxda/dialog_sprites.py) into
gitignored src/png/dialog_sprites/:
  <set>/<k>.png                body + face entry k (8bpp, 128x120), shown
                                with the set's first character's palette
  <set>/layout_<a>_<b>.sprites/.anim   darkFunction layout per unique layout
  palettes/<character>.png     palette swatch (pixel i = color i);
                                the build takes palettes from these
Existing outputs are never overwritten unless --force is passed."""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, dialog_sprites as ds, pngio, rom, sprites  # noqa: E402

DIR = os.path.join(paths.PNG_DIR, 'dialog_sprites')
BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')
# swatch: 16x8 pixels as two 8x8 8bpp tiles, pixel (x, y) = color y*16+x
SWATCH = bytes(y * 16 + t * 8 + x for t in range(2) for y in range(8) for x in range(8))


def render(base: str, tiles: bytes, pal: bytes, width: int, transparent: bool = False) -> None:
    os.makedirs(os.path.dirname(base), exist_ok=True)
    with open(base + '.bin', 'wb') as f:
        f.write(tiles)
    with open(base + '.gbapal', 'wb') as f:
        f.write(pal)
    subprocess.run([BINTOPNG, base + '.bin', str(width), '8'], cwd=paths.ROOT, check=True,
                   stdout=subprocess.DEVNULL)
    os.unlink(base + '.bin')
    os.unlink(base + '.gbapal')
    if transparent:   # OBJ color 0
        pngio.set_transparent(base + '.png', [0])


def fresh(base: str, *exts: str) -> bool:
    return not all(os.path.exists(base + e) for e in exts)


def main() -> int:
    force = '--force' in sys.argv
    d, n = ds.load(), 0
    for im in ds.images(d):
        base = os.path.join(DIR, im['stem'])
        if force or fresh(base, '.png'):
            region = rom.current_region()
            render(base, rom.read_region(region, im['body'], ds.BODY) + rom.read_region(region, im['face'], ds.FACE),
                   rom.read_region(region, im['pal'], ds.PAL_SIZE), 128, transparent=True)
            n += 1
    for off, name in d['pal_names'].items():
        base = os.path.join(DIR, 'palettes', name)
        if force or fresh(base, '.png'):
            render(base, SWATCH, rom.read_region(rom.current_region(), off, ds.PAL_SIZE), 16)
            n += 1
    for lf in ds.layout_files(d):
        base = os.path.join(DIR, lf['stem'])
        if not force and not fresh(base, '.sprites', '.anim'):
            continue
        lay = sprites.parse(lf['layout'])
        assert sprites.pack(lay) == rom.read_region(rom.current_region(), lf['layout'], lay.pop('size')), lf['stem']
        for ext, text in zip(('.sprites', '.anim'), sprites.to_darkfunction(
                lay, lf['image'], 128, 120, os.path.basename(base) + '.sprites')):
            with open(base + ext, 'w') as f:
                f.write(text)
        n += 1
    print(f'Extracted {n} dialog sprite files -> {DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
