#!/usr/bin/env python3
"""Generate tmp/generated/font.S from src/data/font_codes.json and the
src/png/font sheets (layout: tools/gxda/font.py).  The glyph count is the
code-list length (96 for the half-width fonts).  Also font_descriptors.S
(file 0x17F3D14): per text mode the cell width, height and glyph base.
"""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import asmout, cdata, font, paths, region_offsets, rom, textcodec  # noqa: E402

OUT = paths.generated('font.S')


def words(vals: list[int], per: int = 8) -> list[str]:
    return [f'    .hword {", ".join(f"0x{v:04X}" for v in vals[i:i + per])}'
            for i in range(0, len(vals), per)]


def main() -> int:
    chars = json.load(open(os.path.join(paths.DATA_DIR, 'font_codes.json'), encoding='utf-8'))
    codes = [int.from_bytes(textcodec.encode(c), 'big') for c in chars]
    n = len(codes)
    bin_dir = os.path.join(paths.ROOT, 'tmp', 'gfx', 'font')
    os.makedirs(bin_dir, exist_ok=True)
    cd = cdata.CData()
    cd.label('font_codes').hwords16(codes + [0])
    cd.label('font_glyph_count').words32([n])
    fonts = font.fonts()
    offs = region_offsets.offsets_for(rom.current_region())
    pos = offs.map_offset(font.COUNT) + 4
    for name, (base, w, h) in sorted(fonts.items(), key=lambda kv: kv[1][0]):
        k = n if name.startswith('font') else font.HALF_GLYPHS
        rows = font.png_to_rows(os.path.join(paths.PNG_DIR, 'font', f'{name}.png'), w, h, k)
        data = b''.join(struct.pack(f'<{h}H', *g) for g in rows)
        path = os.path.join(bin_dir, f'{name}.bin')
        with open(path, 'wb') as f:
            f.write(data)
        # per-glyph cell sizes; the full fonts end with (0, 0) like the code list
        cd.label(f'{name}_sizes').bytes([w, h] * k)
        if name.startswith('font'):
            cd.bytes([0, 0])
        cd.label(f'{name}_glyphs').bytes(data)
        pos += 2 * (k + name.startswith('font')) + 2 * h * k
        assert pos == base + 2 * h * k, name
    assert pos == offs.map_offset(font.END)
    asmout.write_file(paths.generated('c_src/font.c'),
                      cd.render('format_font.py'))
    desc = cdata.CData()
    desc.label('font_desc_width').words32([w for _, w, _ in fonts.values()])
    desc.label('font_desc_height').words32([h for _, _, h in fonts.values()])
    labels = [f'{name}_glyphs' for name in fonts]
    desc.label('font_desc_glyphs').expr_words(
        [f'(u32){x}' for x in labels], labels)
    asmout.write_file(paths.generated('c_src/font_descriptors.c'),
                      desc.render('format_font.py'))
    print(f'Generated {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
