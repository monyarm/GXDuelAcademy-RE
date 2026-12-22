"""Dialogue fonts: Shift-JIS code list + four 1bpp glyph banks.

File offsets (bus - 0x08000000):
  0x14345A4  sorted SJIS code list, u16 each (glyph index = position;
             binary-searched by F_080DE640).  One entry more than the
             glyph count.
  0x1435474  u32 glyph count
  then per font, in descriptor order half10, half12, font10, font12: a
  {u8 width, u8 height} table (the cell size for every glyph; the full
  fonts' tables have one more entry, (0, 0), like the code list) and the
  glyphs (u16 rows):
  0x1435478  half10: half-width 5x10 font, 96 glyphs (ASCII 0x20-0x7F)
  0x1435CB8  half12: half-width 6x12 font, 96 glyphs
  0x1436678  font10: 10x10, count glyphs (from 0x1437548)
  0x1440954  font12: 12x12, count glyphs (from 0x1441824)
  0x144C9CC  end
Each row's bit 0 is the rightmost pixel of a glyph cell `width` pixels
wide.  Width, height and glyph base per font come from the descriptor
tables at 0x17F3D14 / 0x17F3D24 / 0x17F3D34 (full and half-width, two text
modes each, selected by flag bits in the text state).
"""

import struct

from gxda import paths, pngio, rom

CODES = 0x14345A4
COUNT = 0x1435474
DESC_WIDTH, DESC_HEIGHT, DESC_BASE = 0x17F3D14, 0x17F3D24, 0x17F3D34
NUM_MODES = (DESC_HEIGHT - DESC_WIDTH) // 4   # one word per font
HALF_GLYPHS = 96   # the half-width fonts cover printable ASCII
END = 0x144C9CC
PER_ROW = 32


def fonts() -> dict:
    """name -> (glyph base file offset, width, height), from the ROM."""
    def words(off):
        return struct.unpack(f'<{NUM_MODES}I', rom.read(off, 4 * NUM_MODES))
    out = {}
    for w, h, base in zip(words(DESC_WIDTH), words(DESC_HEIGHT), words(DESC_BASE)):
        out[f'{"half" if w < h else "font"}{h}'] = (base - paths.ROM_BASE, w, h)
    return out


def count(name: str) -> int:
    return HALF_GLYPHS if name.startswith('half') else glyph_count()


def glyph_count() -> int:
    return struct.unpack('<I', rom.read(COUNT, 4))[0]


def codes() -> list[int]:
    n = (COUNT - CODES) // 2
    return list(struct.unpack(f'<{n}H', rom.read(CODES, 2 * n)))


def glyph_rows(name: str) -> list[list[int]]:
    """Per glyph, its u16 rows."""
    base, _, h = fonts()[name]
    n = count(name)
    data = struct.unpack(f'<{n * h}H', rom.read_region(rom.current_region(), base, n * h * 2))
    return [list(data[i * h:(i + 1) * h]) for i in range(n)]


# ---------------------------------------------------------------- PNG
def rows_to_png(path: str, glyphs: list[list[int]], cw: int, h: int) -> None:
    """Glyph sheet: 8-bit grayscale, white ink on black, cw x h cells."""
    assert all(r >> cw == 0 for g in glyphs for r in g), 'ink outside the cell'
    n_rows = -(-len(glyphs) // PER_ROW)
    w, ht = PER_ROW * cw, n_rows * h
    px = bytearray(w * ht)
    for g, rows in enumerate(glyphs):
        x0, y0 = (g % PER_ROW) * cw, (g // PER_ROW) * h
        for y, r in enumerate(rows):
            for x in range(cw):
                if r >> (cw - 1 - x) & 1:
                    px[(y0 + y) * w + x0 + x] = 255
    pngio.write_gray(path, w, ht, bytes(px))


def png_to_rows(path: str, cw: int, h: int, count: int) -> list[list[int]]:
    im = pngio.Image(path)
    assert im.w == PER_ROW * cw, f'{path}: width must be {PER_ROW * cw}'
    glyphs = []
    for g in range(count):
        x0, y0 = (g % PER_ROW) * cw, (g // PER_ROW) * h
        glyphs.append([sum(1 << (cw - 1 - x) for x in range(cw) if im.luminance(x0 + x, y0 + y) >= 128)
                       for y in range(h)])
    return glyphs
