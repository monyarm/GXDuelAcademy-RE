"""Tiled scenes: palette + 4bpp tiles + screen map, three counted sections.

Each count is a u16 stored four times (the repeats double as a header
check):
  N x4, N BGR555 palette words
  T x4, T 4bpp tiles (32 bytes each)
  P x4, P {u16 src, u16 dst} screen-map pairs
src encodes the screen cell (low 6 bits column, minus 32 if > 31; high
byte row group); dst = tile index (bits 0-9), hflip (10), vflip (11),
palette bank (12-15).  See RE/research/card_pile_backgrounds.md.

Editable form: the composed screen as an 8-bit palette PNG (index =
bank * 16 + pixel; every bank's color 0 transparent) plus JSON with the
exact map pairs, tiles not visible on screen, and palette high bits.
Scenes and animations are listed in src/data/scenes.jsonc.
"""

import os
import struct

from gxda import jsonc, paths, pngio, rom

REGISTRY = os.path.join(paths.DATA_DIR, 'scenes.jsonc')
SCREEN_W = 32          # cells per screen row
MAGENTA = (255, 0, 255)


def load() -> list[dict]:
    return jsonc.load_jsonc(REGISTRY)['scenes']


def _count(data: bytes, pos: int) -> int:
    n = struct.unpack_from('<4H', data, pos)
    assert len(set(n)) == 1, f'bad section header at +0x{pos:X}: {n}'
    return n[0]


def parse(off: int) -> dict:
    data = rom.read(off, 8)
    pal_n = _count(data, 0)
    data = rom.read(off, 16 + pal_n * 2)
    tile_n = _count(data, 8 + pal_n * 2)
    tiles_at = 16 + pal_n * 2
    data = rom.read(off, tiles_at + tile_n * 32 + 8)
    pair_n = _count(data, tiles_at + tile_n * 32)
    size = tiles_at + tile_n * 32 + 8 + pair_n * 4
    data = rom.read(off, size)
    return dict(pal=list(struct.unpack_from(f'<{pal_n}H', data, 8)),
                tiles=[data[tiles_at + 32 * t:tiles_at + 32 * (t + 1)] for t in range(tile_n)],
                pairs=[list(p) for p in struct.iter_unpack('<2H', data[size - pair_n * 4:])],
                size=size)


def anim_frames(table: int) -> list[int]:
    """Frame offsets of an animation: its pointer table is immediately
    followed by the first frame, which gives the frame count."""
    first = struct.unpack('<I', rom.read(table, 4))[0] - paths.ROM_BASE
    n = (first - table) // 4
    return [p - paths.ROM_BASE for p in struct.unpack(f'<{n}I', rom.read(table, 4 * n))]


def _cell(src: int) -> int:
    col = src & 0x3F
    col -= 32 if col > 31 else 0
    return col | (src & 0xFF00) >> 3


def cells(pairs: list) -> dict:
    """Screen cell -> dst word; later pairs overwrite earlier ones."""
    out = {}
    for src, dst in pairs:
        out[_cell(src)] = dst
    return out


def _pixel(tile: bytes, x: int, y: int) -> int:
    b = tile[(y * 8 + x) // 2]
    return b >> 4 if x & 1 else b & 15


def compose(s: dict) -> tuple[int, int, bytes]:
    """(width, height, palette-index pixels) of the composed screen."""
    cl = cells(s['pairs'])
    rows = (max(cl) // SCREEN_W + 1) if cl else 1
    w, h = SCREEN_W * 8, rows * 8
    px = bytearray(w * h)
    for pos, dst in cl.items():
        t, hf, vf, bank = dst & 0x3FF, dst >> 10 & 1, dst >> 11 & 1, dst >> 12
        if t >= len(s['tiles']):
            continue
        for y in range(8):
            for x in range(8):
                v = _pixel(s['tiles'][t], 7 - x if hf else x, 7 - y if vf else y)
                px[((pos // SCREEN_W) * 8 + y) * w + (pos % SCREEN_W) * 8 + x] = bank * 16 + v
    return w, h, bytes(px)


def visible_tiles(s_pairs: list, tile_n: int) -> dict:
    """Tile index -> (cell, dst) of its first visible use."""
    out = {}
    for pos, dst in sorted(cells(s_pairs).items()):
        t = dst & 0x3FF
        if t < tile_n and t not in out:
            out[t] = (pos, dst)
    return out


def rgb(c: int) -> tuple:
    return ((c & 31) << 3, (c >> 5 & 31) << 3, (c >> 10 & 31) << 3)


def bgr(r: int, g: int, b: int) -> int:
    return (r >> 3) | (g >> 3) << 5 | (b >> 3) << 10


def export(s: dict, png_path: str) -> dict:
    """Write the composed PNG; return the JSON sidecar."""
    w, h, px = compose(s)
    used = max(px) + 1 if px else 1
    palette = [rgb(c) for c in s['pal']] + [MAGENTA] * max(0, used - len(s['pal']))
    pngio.write_indexed(png_path, w, h, px, palette,
                        transparent=range(0, len(palette), 16))
    vis = visible_tiles(s['pairs'], len(s['tiles']))
    return {'palette_size': len(s['pal']),
            'palette_high_bits': [i for i, c in enumerate(s['pal']) if c & 0x8000],
            'tile_count': len(s['tiles']),
            'hidden_tiles': {str(t): s['tiles'][t].hex() for t in range(len(s['tiles'])) if t not in vis},
            'pairs': s['pairs']}


def rebuild(png_path: str, side: dict) -> tuple[list, bytes, list]:
    """(palette words, tile bytes, pairs) from the edited PNG + sidecar."""
    im = pngio.Image(png_path)
    assert im.ctype == 3, f'{png_path}: must stay an indexed (palette) PNG'
    n = side['palette_size']
    assert len(im.palette) >= n, f'{png_path}: palette shrank below {n} colors'
    high = set(side['palette_high_bits'])
    pal = [bgr(*im.palette[i]) | (0x8000 if i in high else 0) for i in range(n)]
    tile_n = side['tile_count']
    tiles = [bytes.fromhex(side['hidden_tiles'][str(t)]) if str(t) in side['hidden_tiles'] else None
             for t in range(tile_n)]
    for t, (pos, dst) in visible_tiles(side['pairs'], tile_n).items():
        hf, vf, bank = dst >> 10 & 1, dst >> 11 & 1, dst >> 12
        nib = [0] * 64
        for y in range(8):
            for x in range(8):
                v = im.value((pos % SCREEN_W) * 8 + x, (pos // SCREEN_W) * 8 + y)[0]
                assert v >> 4 == bank, (f'{png_path}: cell {pos} uses colors outside '
                                        f'palette bank {bank} (index {v})')
                nib[(7 - y if vf else y) * 8 + (7 - x if hf else x)] = v & 15
        tiles[t] = bytes(nib[i] | nib[i + 1] << 4 for i in range(0, 64, 2))
    return pal, b''.join(tiles), side['pairs']


def entries() -> list[dict]:
    """Registry entries with slug, kind and frame offsets resolved."""
    from gxda import slug
    items = load()
    out = []
    for item, stem in zip(items, slug.unique_slugs([i['name'] for i in items], fallback='scene')):
        if 'table' in item:
            table = int(item['table'], 16)
            out.append(dict(stem=stem, table=table, frames=anim_frames(table)))
        else:
            out.append(dict(stem=stem, table=None, frames=[int(item['offset'], 16)]))
    return out


def frame_files(e: dict) -> list[str]:
    """PNG stem (relative to src/png/scenes) for each frame of an entry."""
    if e['table'] is None:
        return [e['stem']]
    return [f'{e["stem"]}/f{k:02d}' for k in range(len(e['frames']))]
