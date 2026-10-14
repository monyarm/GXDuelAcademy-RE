#!/usr/bin/env python3
"""Build copy of a PNG for tools/pngtobin: padded back to the size its
bins need (index 0 to the right and bottom) when it was trimmed, without
its transparency (pngtobin's PNG library zeroes transparent palette
colors), with its .bitcorr copied along:

  python3 tools/pngpad.py <in.png> <out.png> [<width> <height>]
  python3 tools/pngpad.py <in.png> <out.png> --ui-gfx <dir/asset>   (size from ui_gfx.jsonc)"""

import os
import shutil
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import pngio, ui_gfx  # noqa: E402


def main() -> int:
    src, dst = sys.argv[1], sys.argv[2]
    if len(sys.argv) == 3:
        im = pngio.Image(src)
        w, h = im.w, im.h
    elif sys.argv[3] == '--ui-gfx':
        w, h = ui_gfx.full_size(sys.argv[4])
    else:
        w, h = int(sys.argv[3]), int(sys.argv[4])
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    pngio.resize_indexed(src, dst, w, h, keep_transparency=False)
    corr_src, corr_dst = src[:-4] + '.bitcorr', dst[:-4] + '.bitcorr'
    if os.path.exists(corr_src):
        shutil.copyfile(corr_src, corr_dst)
    elif os.path.exists(corr_dst):
        os.unlink(corr_dst)
    return 0


if __name__ == '__main__':
    sys.exit(main())
