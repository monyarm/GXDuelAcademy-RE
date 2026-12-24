#!/usr/bin/env python3
"""The 8x8 1bpp fonts: 8 row bytes per character, bit 7 = leftmost pixel.

  debug8   file 0x144C9CC, 256 characters (F_080DFD34 reads character c at
           c * 8) -> debug_font.S
  stat8    file 0x10BDC58, 16 characters: 0-9, "AT" "K/" "DE" "F/" "?" "X"
           (the small ATK/DEF figures, drawn by DrawDebugGlyph) -> stat_font.S

  python3 tools/font_1bpp.py export [--force] -> src/png/font/<name>.png
      (16 characters per row, white ink on black)
  python3 tools/font_1bpp.py format           -> tmp/generated/<label>.S"""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, pngio, rom  # noqa: E402

# name: (file offset, characters, label)
FONTS = {'debug8': (0x144C9CC, 256, 'debug_font'), 'stat8': (0x10BDC58, 16, 'stat_font')}
PER_ROW = 16


def png(name: str) -> str:
    return os.path.join(paths.PNG_DIR, 'font', f'{name}.png')


def size(chars: int) -> tuple[int, int]:
    return 8 * min(chars, PER_ROW), 8 * -(-chars // PER_ROW)


def export(force: bool) -> None:
    for name, (at, chars, _) in FONTS.items():
        if os.path.exists(png(name)) and not force:
            continue
        data = rom.read(at, 8 * chars)
        w, h = size(chars)
        px = bytearray(w * h)
        for c in range(chars):
            for r in range(8):
                for x in range(8):
                    if data[8 * c + r] >> (7 - x) & 1:
                        px[((c // PER_ROW) * 8 + r) * w + (c % PER_ROW) * 8 + x] = 255
        os.makedirs(os.path.dirname(png(name)), exist_ok=True)
        pngio.write_gray(png(name), w, h, bytes(px))


def fmt() -> None:
    export(False)
    for name, (_, chars, label) in FONTS.items():
        im = pngio.Image(png(name))
        assert (im.w, im.h) == size(chars), f'{png(name)} must be {size(chars)[0]}x{size(chars)[1]}'
        out = bytearray()
        for c in range(chars):
            for r in range(8):
                out.append(sum(1 << (7 - x) for x in range(8)
                               if im.luminance((c % PER_ROW) * 8 + x, (c // PER_ROW) * 8 + r) >= 128))
        w = cdata.CData().label(label).bytes(out)
        asmout.write_file(paths.generated(f'c_src/{label}.c'),
                          w.render('font_1bpp.py'))


if __name__ == '__main__':
    if sys.argv[1] == 'export':
        export('--force' in sys.argv)
    else:
        fmt()
