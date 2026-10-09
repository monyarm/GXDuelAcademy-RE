"""Dialogue fonts: Shift-JIS code list + two 1bpp glyph banks.

File offsets (bus - 0x08000000):
  0x14345A4  sorted SJIS code list, u16 each (glyph index = position;
             binary-searched by F_080DE640).  One entry more than the
             glyph count.
  0x1435474  u32 glyph count
  0x1435478  small tables, not yet identified (stay raw)
  0x1437548  10-px font: count glyphs x 10 u16 rows
  0x1440954  width-like table, not yet identified (stays raw)
  0x1441824  12-px font: count glyphs x 12 u16 rows
  0x144C9CC  end
Each row's bit 0 is the rightmost pixel of a glyph cell `width` pixels
wide.  Width, height and glyph base per font come from the descriptor
tables at 0x17F3D14 / 0x17F3D24 / 0x17F3D34 (two text modes, selected by
a flag bit in the text state).
"""

import struct
import zlib

from gxda import paths, rom

CODES = 0x14345A4
COUNT = 0x1435474
DESC_WIDTH, DESC_HEIGHT, DESC_BASE = 0x17F3D14, 0x17F3D24, 0x17F3D34
NUM_MODES = (DESC_HEIGHT - DESC_WIDTH) // 8   # two words per table
END = 0x144C9CC
PER_ROW = 32


def fonts() -> dict:
    """name -> (glyph base file offset, width, height), from the ROM."""
    def words(off):
        return struct.unpack(f'<{NUM_MODES}I', rom.read(off, 4 * NUM_MODES))
    out = {}
    for w, h, base in zip(words(DESC_WIDTH), words(DESC_HEIGHT), words(DESC_BASE)):
        out[f'font{h}'] = (base - paths.ROM_BASE, w, h)
    return out


def glyph_count() -> int:
    return struct.unpack('<I', rom.read(COUNT, 4))[0]


def codes() -> list[int]:
    n = (COUNT - CODES) // 2
    return list(struct.unpack(f'<{n}H', rom.read(CODES, 2 * n)))


def glyph_rows(name: str) -> list[list[int]]:
    """Per glyph, its u16 rows."""
    base, _, h = fonts()[name]
    n = glyph_count()
    data = struct.unpack(f'<{n * h}H', rom.read(base, n * h * 2))
    return [list(data[i * h:(i + 1) * h]) for i in range(n)]


# ---------------------------------------------------------------- PNG
def rows_to_png(path: str, glyphs: list[list[int]], cw: int, h: int) -> None:
    """Glyph sheet: 8-bit grayscale, ink black on white, cw x h cells."""
    assert all(r >> cw == 0 for g in glyphs for r in g), 'ink outside the cell'
    n_rows = -(-len(glyphs) // PER_ROW)
    w, ht = PER_ROW * cw, n_rows * h
    px = bytearray(b'\xff' * (w * ht))
    for g, rows in enumerate(glyphs):
        x0, y0 = (g % PER_ROW) * cw, (g // PER_ROW) * h
        for y, r in enumerate(rows):
            for x in range(cw):
                if r >> (cw - 1 - x) & 1:
                    px[(y0 + y) * w + x0 + x] = 0
    raw = b''.join(b'\0' + bytes(px[y * w:(y + 1) * w]) for y in range(ht))

    def chunk(t, d):
        return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d))
    with open(path, 'wb') as f:
        f.write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, ht, 8, 0, 0, 0, 0))
                + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b''))


def _read_png(path: str):
    """Minimal PNG reader -> (w, h, ink(x, y) -> bool).  Handles 8-bit
    gray/RGB/RGBA/gray-alpha and 1/2/4/8-bit palette or gray, any filter."""
    data = open(path, 'rb').read()
    assert data[:8] == b'\x89PNG\r\n\x1a\n', path
    pos, idat, pal = 8, b'', None
    while pos < len(data):
        n, t = struct.unpack('>I4s', data[pos:pos + 8])
        body = data[pos + 8:pos + 8 + n]
        if t == b'IHDR':
            w, h, depth, ctype, _, _, interlace = struct.unpack('>IIBBBBB', body)
            assert interlace == 0, f'{path}: interlaced PNG not supported'
        elif t == b'PLTE':
            pal = [body[i:i + 3] for i in range(0, len(body), 3)]
        elif t == b'IDAT':
            idat += body
        pos += 12 + n
    chans = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[ctype]
    bpp_bits = depth * chans
    stride = (w * bpp_bits + 7) // 8
    step = max(1, bpp_bits // 8)
    raw = zlib.decompress(idat)
    out, prev = [], bytearray(stride)
    for y in range(h):
        ft, line = raw[y * (stride + 1)], bytearray(raw[y * (stride + 1) + 1:(y + 1) * (stride + 1)])
        for i in range(stride):
            a = line[i - step] if i >= step else 0
            b, c = prev[i], prev[i - step] if i >= step else 0
            if ft == 1:
                line[i] = (line[i] + a) & 255
            elif ft == 2:
                line[i] = (line[i] + b) & 255
            elif ft == 3:
                line[i] = (line[i] + (a + b) // 2) & 255
            elif ft == 4:
                p = a + b - c
                pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                line[i] = (line[i] + (a if pa <= pb and pa <= pc else b if pb <= pc else c)) & 255
        out.append(bytes(line))
        prev = line

    def lum(x, y):
        line = out[y]
        if depth < 8:
            per = 8 // depth
            v = (line[x // per] >> (8 - depth * (x % per + 1))) & ((1 << depth) - 1)
            if ctype == 3:
                return sum(pal[v]) / 3
            return v * 255 / ((1 << depth) - 1)
        v = line[x * chans:(x + 1) * chans]
        if ctype == 3:
            return sum(pal[v[0]]) / 3
        return sum(v[:3]) / 3 if ctype in (2, 6) else v[0]
    return w, h, lambda x, y: lum(x, y) < 128


def png_to_rows(path: str, cw: int, h: int, count: int) -> list[list[int]]:
    w, ht, ink = _read_png(path)
    assert w == PER_ROW * cw, f'{path}: width must be {PER_ROW * cw}'
    glyphs = []
    for g in range(count):
        x0, y0 = (g % PER_ROW) * cw, (g // PER_ROW) * h
        glyphs.append([sum(1 << (cw - 1 - x) for x in range(cw) if ink(x0 + x, y0 + y))
                       for y in range(h)])
    return glyphs
