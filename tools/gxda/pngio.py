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


def write_indexed(path: str, w: int, h: int, px: bytes, palette: list, transparent=()) -> None:
    """8-bit palette PNG; palette = [(r, g, b)], transparent = indices."""
    raw = b''.join(b'\0' + px[y * w:(y + 1) * w] for y in range(h))
    plte = b''.join(bytes(c) for c in palette)
    trns = bytes(0 if i in set(transparent) else 255 for i in range(len(palette)))
    with open(path, 'wb') as f:
        f.write(b'\x89PNG\r\n\x1a\n' + _chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 3, 0, 0, 0))
                + _chunk(b'PLTE', plte) + _chunk(b'tRNS', trns)
                + _chunk(b'IDAT', zlib.compress(raw, 9)) + _chunk(b'IEND', b''))


class Image:
    """Decoded PNG: .w, .h, .ctype, .depth, .palette [(r,g,b)], value(x, y)."""

    def __init__(self, path: str):
        data = open(path, 'rb').read()
        assert data[:8] == b'\x89PNG\r\n\x1a\n', path
        pos, idat, self.palette = 8, b'', []
        while pos < len(data):
            n, t = struct.unpack('>I4s', data[pos:pos + 8])
            body = data[pos + 8:pos + 8 + n]
            if t == b'IHDR':
                self.w, self.h, self.depth, self.ctype, _, _, interlace = struct.unpack('>IIBBBBB', body)
                assert interlace == 0, f'{path}: interlaced PNG not supported'
            elif t == b'PLTE':
                self.palette = [tuple(body[i:i + 3]) for i in range(0, len(body), 3)]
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
