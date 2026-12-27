"""Duel cut-ins (_F_08094708): per character two 8bpp OBJ tile blocks
(16x16 tiles each), one 128-color palette and two sprite layouts.

ROM layout (file offsets), each table = null word + one pointer per
character, immediately followed by what it points to:
  TILES     -> per character {block 0, block 1} -> 0x4000-byte blocks
  PALETTES  -> 256-byte palettes
  LAYOUTS   -> per character {layout 0, layout 1} -> sprite layouts
The loader (CopyTilesToPaletteBank) adds the palette's OBJ slot (112) to every nonzero
pixel, so a pixel value v is color v of the character's palette.
Characters are characters.json ids 1..N in table order.
"""

import struct

from gxda import characters, paths, region_offsets, rom, slug, sprites

TILES, PALETTES, LAYOUTS = 0x114D17C, 0x118D1E0, 0x118DA04
BLOCK = 0x4000          # 16x16 8bpp tiles
PAL_SIZE = 256
BLOCKS = 2              # per character


def _region_offs():
    region = rom.current_region()
    return region, region_offsets.offsets_for(region)


def _ptrs(at: int, n: int) -> list[int]:
    region, _ = _region_offs()
    return [p - paths.ROM_BASE for p in struct.unpack(f'<{n}I', rom.read_region(region, at, 4 * n))]


def count() -> int:
    _, offs = _region_offs()
    tiles = offs.map_offset(TILES)
    first = _ptrs(tiles + 4, 1)[0]
    return (first - tiles) // 4 - 1


def load() -> list[dict]:
    """[dict(stem, tiles=[off, off], pal=off, layouts=[off, off])]"""
    n = count()
    chars = characters.load()
    stems = slug.unique_slugs([chars[i + 1].get('names', {}).get('en') or f'cutin_{i + 1}' for i in range(n)],
                              strip_escapes=True, fallback='cutin')
    _, offs = _region_offs()
    out = []
    for i, (t, p, l) in enumerate(zip(_ptrs(offs.map_offset(TILES) + 4, n), _ptrs(offs.map_offset(PALETTES) + 4, n), _ptrs(offs.map_offset(LAYOUTS) + 4, n))):
        out.append(dict(stem=stems[i], tiles=_ptrs(t, BLOCKS), pal=p, layouts=_ptrs(l, BLOCKS)))
    return out


def end() -> int:
    """File offset just past the last layout."""
    last = load()[-1]['layouts'][-1]
    return last + sprites.parse(last)['size']


def sheet(blocks: list[bytes]) -> bytes:
    """8bpp tiles of the image: the blocks side by side."""
    row = 64 * 16
    return b''.join(b[r:r + row] for r in range(0, BLOCK, row) for b in blocks)


def split(tiles: bytes) -> list[bytes]:
    row = 64 * 16
    rows = [tiles[i:i + row] for i in range(0, len(tiles), row)]
    return [b''.join(rows[k::BLOCKS]) for k in range(BLOCKS)]


def shift_cols(lay: dict, cols: int) -> dict:
    return dict(lay, frames=[[dict(o, tile=[o['tile'][0] + cols, o['tile'][1]]) for o in f]
                             for f in lay['frames']])
