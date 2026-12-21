#!/usr/bin/env python3
"""Extract the dialogue fonts from original.gba.

  src/data/font_codes.json   committed glyph index -> character (Shift-JIS
                             decoded by gxda.textcodec; one entry per glyph)
  src/png/font/font<h>.png   one sheet per font (sizes from the ROM's
                             font descriptors), 32 glyphs per row; gitignored
White pixels are ink (black background).  Layout: tools/gxda/font.py.  Existing outputs are
never overwritten unless --force is passed; `make export-font` resets both.
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import font, paths, textcodec  # noqa: E402

CODES_JSON = os.path.join(paths.DATA_DIR, 'font_codes.json')
PNG_DIR = os.path.join(paths.PNG_DIR, 'font')


def main() -> int:
    force = '--force' in sys.argv
    codes = font.codes()
    assert codes[-1] == 0 and len(codes) - 1 == font.glyph_count()
    if force or not os.path.exists(CODES_JSON):
        chars = [textcodec.decode(c.to_bytes(2, 'big')) for c in codes[:-1]]
        with open(CODES_JSON, 'w', encoding='utf-8') as f:
            json.dump(chars, f, ensure_ascii=False, indent=0)
            f.write('\n')
    os.makedirs(PNG_DIR, exist_ok=True)
    for name, (_, w, h) in font.fonts().items():
        path = os.path.join(PNG_DIR, f'{name}.png')
        if force or not os.path.exists(path):
            font.rows_to_png(path, font.glyph_rows(name), w, h)
    print(f'Extracted {len(codes) - 1} font glyphs -> {PNG_DIR}, {CODES_JSON}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
