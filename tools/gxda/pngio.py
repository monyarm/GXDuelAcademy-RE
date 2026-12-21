"""Minimal stdlib PNG reader/writer for the asset tools (no Pillow).

read() handles non-interlaced PNGs of any color type, bit depth 1-8 and
any filter, so files re-saved by image editors work.
"""

import struct
import zlib


def _chunk(t: bytes, d: bytes) -> bytes:
    return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d))


def write_gray(path: str, w: int, h: int, px: bytes) -> None:
    raw = b''.join(b'\0' + px[y * w:(y + 1) * w] for y in range(h))
    with open(path, 'wb') as f:
        f.write(b'\x89PNG\r\n\x1a\n' + _chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 0, 0, 0, 0))
                + _chunk(b'IDAT', zlib.compress(raw, 9)) + _chunk(b'IEND', b''))


def pack_high_bits(colors) -> bytes:
    """Packed GBA palette bit-15 mask for the `gXPh` chunk: bit i of byte
    i // 8 is bit 15 of palette entry i (LSB first); empty when none set."""
    out = bytearray((len(colors) + 7) // 8)
    for i, c in enumerate(colors):
        if c & 0x8000:
            out[i // 8] |= 1 << (i % 8)
    return bytes(out).rstrip(b'\0')


def write_indexed(path: str, w: int, h: int, px: bytes, palette: list, transparent=(),
                  high_bits: bytes = b'') -> None:
    """8-bit palette PNG; palette = [(r, g, b)], transparent = indices."""
    raw = b''.join(b'\0' + px[y * w:(y + 1) * w] for y in range(h))
    plte = b''.join(bytes(c) for c in palette)
    trns = bytes(0 if i in set(transparent) else 255 for i in range(len(palette)))
    chunks = [_chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 3, 0, 0, 0)), _chunk(b'PLTE', plte)]
    if high_bits:
        chunks.append(_chunk(b'gXPh', high_bits))
    chunks += [_chunk(b'tRNS', trns), _chunk(b'IDAT', zlib.compress(raw, 9)), _chunk(b'IEND', b'')]
    with open(path, 'wb') as f:
        f.write(b'\x89PNG\r\n\x1a\n' + b''.join(chunks))


def write_rgb(path: str, w: int, h: int, px: list) -> None:
    """8-bit truecolor PNG; px = [(r, g, b)] row-major."""
    raw = b''.join(b'\0' + b''.join(bytes(c) for c in px[y * w:(y + 1) * w]) for y in range(h))
    with open(path, 'wb') as f:
        f.write(b'\x89PNG\r\n\x1a\n' + _chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
                + _chunk(b'IDAT', zlib.compress(raw, 9)) + _chunk(b'IEND', b''))


class Image:
    """Decoded PNG: .w, .h, .ctype, .depth, .palette [(r,g,b)], value(x, y)."""

    def __init__(self, path, data: bytes = None):
        data = data if data is not None else open(path, 'rb').read()
        assert data[:8] == b'\x89PNG\r\n\x1a\n', path
        pos, idat, self.palette, self.high_bits = 8, b'', [], b''
        while pos < len(data):
            n, t = struct.unpack('>I4s', data[pos:pos + 8])
            body = data[pos + 8:pos + 8 + n]
            if t == b'IHDR':
                self.w, self.h, self.depth, self.ctype, _, _, interlace = struct.unpack('>IIBBBBB', body)
                assert interlace == 0, f'{path}: interlaced PNG not supported'
            elif t == b'PLTE':
                self.palette = [tuple(body[i:i + 3]) for i in range(0, len(body), 3)]
            elif t == b'gXPh':
                self.high_bits = body
            elif t == b'IDAT':
                idat += body
            pos += 12 + n
        self.chans = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[self.ctype]
        bits = self.depth * self.chans
        stride = (self.w * bits + 7) // 8
        step = max(1, bits // 8)
        raw = zlib.decompress(idat)
        self.rows, prev = [], bytearray(stride)
        for y in range(self.h):
            ft = raw[y * (stride + 1)]
            line = bytearray(raw[y * (stride + 1) + 1:(y + 1) * (stride + 1)])
            for i in range(stride):
                a = line[i - step] if i >= step else 0
                b, c = prev[i], (prev[i - step] if i >= step else 0)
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
            self.rows.append(bytes(line))
            prev = line

    def high_bit(self, i: int) -> int:
        """GBA palette bit 15 of entry i from the `gXPh` chunk (0 if absent)."""
        if i < 0 or i // 8 >= len(self.high_bits):
            return 0
        return (self.high_bits[i // 8] >> (i % 8)) & 1

    def palette_word(self, i: int) -> int:
        """16-bit GBA palette word for entry i, including bit 15."""
        r, g, b = self.palette[i]
        return (r >> 3) | ((g >> 3) << 5) | ((b >> 3) << 10) | (self.high_bit(i) << 15)

    def value(self, x: int, y: int) -> tuple:
        """Raw sample(s) at (x, y): palette index or channel values."""
        line = self.rows[y]
        if self.depth < 8:
            per = 8 // self.depth
            return ((line[x // per] >> (8 - self.depth * (x % per + 1))) & ((1 << self.depth) - 1),)
        return tuple(line[x * self.chans:(x + 1) * self.chans])

    def luminance(self, x: int, y: int) -> float:
        v = self.value(x, y)
        if self.ctype == 3:
            return sum(self.palette[v[0]]) / 3
        if self.depth < 8:
            return v[0] * 255 / ((1 << self.depth) - 1)
        return sum(v[:3]) / 3 if self.ctype in (2, 6) else v[0]


def write_apng_indexed(path: str, w: int, h: int, frames: list, palette: list, delays: list,
                       transparent=(), high_bits: bytes = b'') -> None:
    """Animated 8-bit palette PNG: frames = [pixels], delays = [(num, den)]
    seconds per frame; every frame is full size and replaces the last."""
    trns = bytes(0 if i in set(transparent) else 255 for i in range(len(palette)))
    out = [b'\x89PNG\r\n\x1a\n', _chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 3, 0, 0, 0)),
           _chunk(b'acTL', struct.pack('>II', len(frames), 0)),
           _chunk(b'PLTE', b''.join(bytes(c) for c in palette))]
    if high_bits:
        out.append(_chunk(b'gXPh', high_bits))
    out.append(_chunk(b'tRNS', trns))
    seq = 0
    for k, (px, (num, den)) in enumerate(zip(frames, delays)):
        out.append(_chunk(b'fcTL', struct.pack('>IIIIIHHBB', seq, w, h, 0, 0, num, den, 1, 0)))
        seq += 1
        data = zlib.compress(b''.join(b'\0' + px[y * w:(y + 1) * w] for y in range(h)), 9)
        if k == 0:
            out.append(_chunk(b'IDAT', data))
        else:
            out.append(_chunk(b'fdAT', struct.pack('>I', seq) + data))
            seq += 1
    out.append(_chunk(b'IEND', b''))
    with open(path, 'wb') as f:
        f.write(b''.join(out))


def read_apng_frames(path: str) -> list:
    """Frames of an indexed APNG as full-canvas Images, composited per the
    fcTL offsets, dispose and blend ops (blend 'over' treats tRNS-0
    indices as transparent).  A plain PNG gives one frame."""
    data = open(path, 'rb').read()
    head, pos, chunks = data[:8], 8, []
    while pos < len(data):
        n, t = struct.unpack('>I4s', data[pos:pos + 8])
        chunks.append((t, data[pos + 8:pos + 8 + n]))
        pos += 12 + n
    ihdr = next(b for t, b in chunks if t == b'IHDR')
    W, H = struct.unpack('>II', ihdr[:8])
    common = b''.join(_chunk(t, b) for t, b in chunks if t in (b'PLTE', b'gXPh', b'tRNS'))
    trns = next((b for t, b in chunks if t == b'tRNS'), b'')
    frames, cur = [], None
    for t, b in chunks:
        if t == b'fcTL':
            cur = dict(ctl=struct.unpack('>IIIIIHHBB', b), data=b'')
            frames.append(cur)
        elif t == b'IDAT' and cur is not None:
            cur['data'] += b
        elif t == b'fdAT':
            cur['data'] += b[4:]
    if not frames:          # plain PNG
        return [Image(path, data)]
    canvas, out = bytearray(W * H), []
    for f in frames:
        _, w, h, x0, y0, _, _, dispose, blend = f['ctl']
        sub = Image(None, head + _chunk(b'IHDR', struct.pack('>II', w, h) + ihdr[8:]) + common
                    + _chunk(b'IDAT', f['data']) + _chunk(b'IEND', b''))
        before = bytes(canvas)
        for y in range(h):
            for x in range(w):
                v = sub.value(x, y)[0]
                if blend == 1 and v < len(trns) and trns[v] == 0:
                    continue
                canvas[(y0 + y) * W + x0 + x] = v
        out.append(Image(None, head + _chunk(b'IHDR', ihdr) + common + _chunk(
            b'IDAT', zlib.compress(b''.join(b'\0' + canvas[y * W:(y + 1) * W] for y in range(H))))
            + _chunk(b'IEND', b'')))
        if dispose == 1:
            for y in range(h):
                canvas[(y0 + y) * W + x0:(y0 + y) * W + x0 + w] = bytes(w)
        elif dispose == 2:
            canvas[:] = before
    return out


def set_transparent(path: str, indices) -> None:
    """Rewrite an indexed PNG's tRNS chunk so exactly `indices` are
    transparent (GBA color 0 of a palette or bank); pixels are untouched."""
    data = open(path, 'rb').read()
    out, pos, n_pal = [data[:8]], 8, 0
    while pos < len(data):
        n, t = struct.unpack('>I4s', data[pos:pos + 8])
        body = data[pos + 8:pos + 8 + n]
        if t == b'PLTE':
            n_pal = n // 3
            out.append(data[pos:pos + 12 + n])
            idx = set(indices)
            out.append(_chunk(b'tRNS', bytes(0 if i in idx else 255 for i in range(n_pal))))
        elif t != b'tRNS':
            out.append(data[pos:pos + 12 + n])
        pos += 12 + n
    with open(path, 'wb') as f:
        f.write(b''.join(out))


def _transparent(data: bytes) -> list[int]:
    pos = 8
    while pos < len(data):
        n, t = struct.unpack('>I4s', data[pos:pos + 8])
        if t == b'tRNS':
            return [i for i, a in enumerate(data[pos + 8:pos + 8 + n]) if a == 0]
        pos += 12 + n
    return []


def resize_indexed(src: str, dst: str, w: int, h: int, keep_transparency: bool = True) -> None:
    """Copy an 8-bit palette PNG cropped or padded (with index 0) to w x h
    from the top-left, keeping its palette (and transparency unless told
    not to)."""
    im, data = Image(src), open(src, 'rb').read()
    assert im.ctype == 3, f'{src}: must be a palette PNG'
    px = bytes(im.value(x, y)[0] if x < im.w and y < im.h else 0 for y in range(h) for x in range(w))
    write_indexed(dst, w, h, px, im.palette, transparent=_transparent(data) if keep_transparency else (),
                  high_bits=im.high_bits)


def trim_box(path: str) -> tuple[int, int]:
    """(w, h) after dropping right columns and bottom rows of index 0."""
    im = Image(path)
    cols = [x for x in range(im.w) if any(im.value(x, y)[0] for y in range(im.h))]
    rows = [y for y in range(im.h) if any(im.value(x, y)[0] for x in range(im.w))]
    return (cols[-1] + 1 if cols else 1), (rows[-1] + 1 if rows else 1)
