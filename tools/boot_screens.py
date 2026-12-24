#!/usr/bin/env python3
"""Boot screens: full-screen mode-4 bitmaps (file 0x5EF6F8, 0x5F8D20,
0x602348; the next starts where one ends).  The first, an unused
"KONAMI Computer Entertainment Japan" logo, nothing loads; the other two
are loaded by ShowBitmapScreen.  Format:
u32 color count, BGR555 colors, u16 width, u16 height, width*height
palette indices (linear, not tiled), padded to 4.

  python3 tools/boot_screens.py export [--force]  -> src/png/boot/<name>.png
Names come from src/data/boot_screens.jsonc; the count from the ROM.
  python3 tools/boot_screens.py format           -> tmp/generated/boot_screens.S
No color uses bit 15, so the PNG palette holds every bit."""

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, jsonc, paths, pngio, rom  # noqa: E402
from gxda.scenes import bgr, rgb  # noqa: E402

FIRST, END = 0x5EF6F8, 0x60BA48
DIR = os.path.join(paths.PNG_DIR, 'boot')
NAMES = os.path.join(paths.DATA_DIR, 'boot_screens.jsonc')


def names() -> list:
    return jsonc.load_jsonc(NAMES)


def screens():
    off = FIRST
    while off < END:
        n = struct.unpack('<I', rom.read(off, 4))[0]
        pal = struct.unpack(f'<{n}H', rom.read(off + 4, 2 * n))
        w, h = struct.unpack('<2H', rom.read(off + 4 + 2 * n, 4))
        size = 8 + 2 * n + w * h
        yield pal, w, h, rom.read(off + 8 + 2 * n, w * h)
        off += size + (-size % 4)


def export(force: bool) -> None:
    os.makedirs(DIR, exist_ok=True)
    found = list(screens())
    assert len(found) == len(names()), f'{NAMES}: {len(names())} names, {len(found)} screens'
    for name, (pal, w, h, px) in zip(names(), found):
        path = os.path.join(DIR, f'{name}.png')
        if force or not os.path.exists(path):
            assert not any(c & 0x8000 for c in pal)
            pngio.write_indexed(path, w, h, px, [rgb(c) for c in pal])


def fmt() -> None:
    export(False)
    out = cdata.CData()
    for name in names():
        path = os.path.join(DIR, f'{name}.png')
        im = pngio.Image(path)
        px = bytes(im.value(x, y)[0] for y in range(im.h) for x in range(im.w))
        assert max(px) < len(im.palette), path
        out.label(f'boot_screen_{name}').words32([len(im.palette)])
        out.hwords16([bgr(*c) for c in im.palette]).hwords16([im.w, im.h]).bytes(px).balign(4)
    asmout.write_file(paths.generated('c_src/boot_screens.c'),
                      out.render('boot_screens.py'))


if __name__ == '__main__':
    if sys.argv[1] == 'export':
        export('--force' in sys.argv)
    else:
        fmt()
