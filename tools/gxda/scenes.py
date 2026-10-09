"""Tiled-scene graphics (menu/UI backgrounds, card piles).

Each scene is three counted sections; every count is a u16 stored four
times (the repeats act as a header check):
  N x4, N BGR555 palette words
  T x4, T 4bpp tiles (32 bytes each)
  P x4, P {u16 src, u16 dst} screen-map pairs
See RE/research/card_pile_backgrounds.md.  Scene file offsets are listed
in src/data/scenes.jsonc.
"""

import os
import struct

from gxda import jsonc, paths, rom

REGISTRY = os.path.join(paths.DATA_DIR, 'scenes.jsonc')
PNG_SUBDIR = 'scenes'


def load() -> list[int]:
    return [int(x, 16) for x in jsonc.load_jsonc(REGISTRY)['scenes']]


def stem(off: int) -> str:
    return f'{off:07X}'


def _count(data: bytes, pos: int) -> int:
    n = struct.unpack_from('<4H', data, pos)
    assert len(set(n)) == 1, f'bad section header at +0x{pos:X}: {n}'
    return n[0]


def parse(off: int) -> dict:
    """Decode the scene at a file offset; returns pal, tiles, pairs, size."""
    head = rom.read(off, 8)
    pal_n = _count(head, 0)
    data = rom.read(off, 8 + pal_n * 2 + 8)
    tile_n = _count(data, 8 + pal_n * 2)
    tiles_at = 8 + pal_n * 2 + 8
    data = rom.read(off, tiles_at + tile_n * 32 + 8)
    pair_n = _count(data, tiles_at + tile_n * 32)
    size = tiles_at + tile_n * 32 + 8 + pair_n * 4
    data = rom.read(off, size)
    pal = list(struct.unpack_from(f'<{pal_n}H', data, 8))
    pairs = [list(p) for p in struct.iter_unpack('<2H', data[size - pair_n * 4:])]
    return dict(pal=pal, tiles=data[tiles_at:tiles_at + tile_n * 32],
                pairs=pairs, size=size)


def sheet_width(tile_n: int) -> int:
    """Tile-sheet width in pixels: widest divisor of tile_n up to 16 tiles."""
    return 8 * max(w for w in range(1, 17) if tile_n % w == 0)
