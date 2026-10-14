"""4bpp tile sheets (one or several 16-color palettes) listed in
src/data/ui_gfx.jsonc."""

import os

import struct

from gxda import jsonc, paths, rom

REGISTRY = os.path.join(paths.DATA_DIR, 'ui_gfx.jsonc')


def load() -> dict:
    """asset -> dict(dir, label, tiles, sizes, size, width, palettes,
    own_palettes, pal_labels, image, layout, group).
    tiles = file offsets of the sheet's parts (one, or several sheets of
    `width` tiles each, shown side by side in one image); sizes = their byte
    sizes (a shorter part is padded with blank rows in the image).
    image = the sheet's PNG stem (relative to src/png): one 8bpp image with
    the sheet drawn once per palette, the copies stacked vertically (copy i
    uses colors 16i..16i+15 = palette i).  pal_labels = one label per
    palette.  An entry with "palettes_from" draws with another asset's
    palettes ("asset" = all of them, "asset/name" = one) and does not own
    (emit) a palette block itself.
    layout = file offset of the sprite layout drawing the sheet (or None).
    trim = the image drops blank (color 0) columns on the right; the build
    pads them back (tools/pngpad.py)."""
    raw = jsonc.load_jsonc(REGISTRY)
    out = {}
    for name, d in raw.items():
        pf = d.get('palettes_from', '')
        src = raw[pf.split('/')[0]] if pf else d
        group = _group(d) if 'tiles_table' in d else None
        if group:
            d = dict(d, tiles=hex(group['start']), size=hex(group['end'] - group['start']))
        parts = [int(t, 16) for t in (d['tiles'] if isinstance(d['tiles'], list) else [d['tiles']])]
        p = int(src['palettes'], 16)
        sizes = [int(z, 16) for z in d['size']] if isinstance(d.get('size'), list) else \
            [int(d['size'], 16) if 'size' in d else p - parts[0]] * len(parts)
        for z in sizes:
            assert z % (32 * d['width']) == 0, f'{name}: {z // 32} tiles do not fill rows of {d["width"]}'
        base = f'{d.get("dir", "ui")}/{name}'
        label = base.replace('/', '_')
        if '/' in pf:       # one palette of another asset
            p += 32 * src['names'].index(pf.split('/')[1])
            pals = [f'{label}_pal']
        else:
            pals = [f'{label}_pal_{n}' for n in src['names']] if 'names' in src else [f'{label}_pal']
        out[name] = dict(dir=d.get('dir', 'ui'), label=label, tiles=parts, sizes=sizes, size=max(sizes),
                         width=d['width'], palettes=p, own_palettes=not pf, pal_labels=pals,
                         image=f'{base}/sheet' if group else base,
                         layout=int(d['layout'], 16) if 'layout' in d else None, group=group,
                         trim=bool(d.get('trim')))
    return out


def full_size(image: str) -> tuple[int, int]:
    """Pixel size of a sheet image before trimming (see "trim")."""
    d = next(d for d in load().values() if d['image'] == image)
    return 8 * d['width'] * len(d['tiles']), d['size'] // (4 * d['width']) * len(d['pal_labels'])


def _group(d: dict) -> dict:
    """A table pair: "layouts_table" (null, then one layout pointer per
    entry, followed by the layouts) and "tiles_table" (null, then each
    layout's tile pointer, followed by one shared tile block).  Each tile
    pointer is a row offset into the block; the block ends after the last
    row any layout draws."""
    from gxda import sprites
    lt, tt = int(d['layouts_table'], 16), int(d['tiles_table'], 16)

    def ptrs(table):
        first = struct.unpack('<I', rom.read(table + 4, 4))[0] - paths.ROM_BASE
        n = (first - table) // 4 - 1
        return [p - paths.ROM_BASE for p in struct.unpack(f'<{n}I', rom.read(table + 4, 4 * n))]
    lays, tiles = ptrs(lt), ptrs(tt)
    assert len(lays) == len(tiles), f'{lt:#x}: {len(lays)} layouts, {len(tiles)} tile pointers'
    row, start = 32 * d['width'], tiles[0]
    end, out = start, []
    for lp, tp in zip(lays, tiles):
        assert (tp - start) % row == 0 and tp >= start, f'tile pointer {tp:#x} not on a row of {start:#x}'
        lay = sprites.parse(lp)
        rows = max(o['tile'][1] + int(o['size'].split('x')[1]) // 8 for f in lay['frames'] for o in f)
        end = max(end, tp + rows * row)
        out.append(dict(layout=lp, size=lay['size'], row=(tp - start) // row))
    assert lays[0] == lt + 4 * (len(lays) + 1), 'layouts do not follow their table'
    assert tiles[0] == tt + 4 * (len(tiles) + 1), 'tiles do not follow their table'
    return dict(layouts_table=lt, tiles_table=tt, layouts=out, start=start, end=end)


def sheet(d: dict, parts: list[bytes]) -> bytes:
    """Tiles of the side-by-side image (row-major) from the parts' tiles."""
    row = 32 * d['width']
    return b''.join(p[r:r + row].ljust(row, b'\0') for r in range(0, d['size'], row) for p in parts)


def split(d: dict, tiles: bytes) -> list[bytes]:
    """Inverse of sheet()."""
    n, row = len(d['tiles']), 32 * d['width']
    rows = [tiles[i:i + row] for i in range(0, len(tiles), row)]
    return [b''.join(rows[k::n])[:z] for k, z in enumerate(d['sizes'])]


def art_names() -> list:
    """Every sheet PNG stem, relative to src/png."""
    return [d['image'] for d in load().values()]


def stack(tiles4: bytes, n: int) -> bytes:
    """8bpp tiles of the stacked image: the 4bpp sheet once per palette,
    copy i using colors 16i + v."""
    plain = bytes(b for x in tiles4 for b in (x & 15, x >> 4))
    return b''.join(bytes(16 * i + v for v in plain) for i in range(n))


def unstack(tiles8: bytes, n: int, where: str) -> bytes:
    """4bpp sheet from the stacked image; every copy must draw the same
    pixels in its own palette."""
    k = len(tiles8) // n
    first = tiles8[:k]
    for i in range(n):
        if tiles8[i * k:(i + 1) * k] != bytes(16 * i + (v & 15) for v in first) or max(first, default=0) > 15:
            raise SystemExit(f'{where}: copy {i} does not draw the same pixels as copy 0 in palette '
                             f'{i} (colors {16 * i}-{16 * i + 15})')
    return bytes(first[j] | first[j + 1] << 4 for j in range(0, k, 2))


def layout_names() -> list:
    """<dir>/<asset> stem (relative to src/png) of every sprite layout; the
    layout is <stem>.sprites + <stem>.anim (darkFunction Editor)."""
    out = []
    for a, d in load().items():
        if d['layout'] is not None:
            out.append(f'{d["dir"]}/{a}')
        if d['group']:
            out += [f'{d["dir"]}/{a}/{i}' for i in range(1, len(d['group']['layouts']) + 1)]
    return out


def shift_rows(lay: dict, rows: int) -> dict:
    """Layout with every object's tile row moved by `rows` (group layouts
    are stored relative to their own tile pointer, edited relative to the
    group's sheet)."""
    return dict(lay, frames=[[dict(o, tile=[o['tile'][0], o['tile'][1] + rows]) for o in f]
                             for f in lay['frames']])
