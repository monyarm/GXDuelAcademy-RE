"""4bpp tile sheets (one or several 16-color palettes) listed in
src/data/ui_gfx.jsonc."""

import os

import struct

from gxda import card_frames, jsonc, paths, region_offsets, rom

REGISTRY = os.path.join(paths.DATA_DIR, 'ui_gfx.jsonc')


def load(region=None) -> dict:
    """asset -> dict(dir, label, tiles, sizes, size, width, palettes,
    pal_at, own_palettes, pal_labels, image, layout, group).
    tiles = file offsets of the sheet's parts (one, or several sheets of
    `width` tiles each, shown side by side in one image); sizes = their byte
    sizes (a shorter part, or a partial last row, is padded with blank tiles in
    the image and cut back on rebuild).
    image = the sheet's PNG stem (relative to src/png): one 8bpp image with
    the sheet drawn once per palette, the copies stacked vertically (copy i
    uses colors 16i..16i+15 = palette i).  pal_labels = one label per
    palette.  An entry with "palettes_from" draws with another asset's
    palettes ("asset" = all of them, "asset/name" = one) and does not own
    (emit) a palette block itself; "view_palettes" (file offset) shows the
    sheet with a palette some other source owns.  "palettes" is the offset
    of consecutive palettes, or a list of offsets (one per palette) when
    they are apart; pal_at = the offset of each palette, and each run of
    adjacent palettes is emitted as its own <asset>_palettes[_<k>].S.
    layout = file offset of the sprite layout drawing the sheet (or None).
    trim = the image drops blank (color 0) columns on the right; the build
    pads them back (tools/pngpad.py).
    draw_by_layout = each copy shows only the tiles the sprite layouts draw
    with that palette (tiles no layout uses stay in copy 0); otherwise every
    copy draws the whole sheet.  palette_tiles = {palette name pattern
    (fnmatch): [[tile x, tile y, width, height], ...]}: the copies of the
    matching palettes show only those tiles (what the game draws with that
    palette); other copies show the whole sheet."""
    from gxda import rom
    region = region or rom.current_region()
    raw = jsonc.load_jsonc(REGISTRY)
    for d in raw.values():
        if 'names_from' in d:
            d['names'] = card_frames.palette_names(d)
    offs = region_offsets.offsets_for(region)
    if region:
        cfg = jsonc.load_jsonc(os.path.join(paths.DATA_DIR, 'regions.jsonc'))
        for name, over in cfg.get(region, {}).get('ui_gfx_structure', {}).items():
            if name in raw:
                raw[name] = dict(raw[name], **over)
    if not offs.identity:
        def mapped(v):
            if isinstance(v, list):
                return [hex(offs.map_offset(int(x, 16))) for x in v]
            return hex(offs.map_offset(int(v, 16)))
        for name, d in list(raw.items()):
            d = dict(d)
            if 'size' in d and 'tiles' in d:
                # derive tile sizes from the US object spans (whole 32-byte tiles)
                options = d['tiles'] if isinstance(d['tiles'], list) else [d['tiles']]
                us_sizes = d['size'] if isinstance(d['size'], list) else [d['size']] * len(options)
                us_tiles = [int(x, 16) for x in options]
                sizes = []
                for t, z in zip(us_tiles, us_sizes):
                    sizes.append(hex(offs.object_size(t, int(z, 16)) // 32 * 32))
                d['size'] = sizes if isinstance(d['size'], list) else sizes[0]
            for key in ('tiles', 'palettes', 'view_palettes', 'layout', 'tiles_table', 'layouts_table'):
                if key in d and d[key] is not None:
                    d[key] = mapped(d[key])
            raw[name] = d
    out = {}
    for name, d in raw.items():
        pf = d.get('palettes_from', '')
        src = raw[pf.split('/')[0]] if pf else d
        group = _group(d, region) if 'tiles_table' in d else None
        if group:
            d = dict(d, tiles=hex(group['start']), size=hex(group['end'] - group['start']))
        parts = [int(t, 16) for t in (d['tiles'] if isinstance(d['tiles'], list) else [d['tiles']])]
        pv = src['view_palettes' if 'view_palettes' in src else 'palettes']
        p = int(pv[0] if isinstance(pv, list) else pv, 16)
        sizes = [int(z, 16) for z in d['size']] if isinstance(d.get('size'), list) else \
            [int(d['size'], 16) if 'size' in d else p - parts[0]] * len(parts)
        for z in sizes:     # a partial last row is padded with blank tiles in the image
            assert z % 32 == 0, f'{name}: size {z:#x} is not whole tiles'
        base = f'{d.get("dir", "ui")}/{name}'
        label = base.replace('/', '_')
        pals = [f'{label}_pal_{n}' for n in src['names']] if 'names' in src else [f'{label}_pal']
        # one offset per palette ("palettes" may list them when they are apart)
        pal_at = [int(x, 16) for x in pv] if isinstance(pv, list) else [p + 32 * i for i in range(len(pals))]
        if '/' in pf:       # one palette of another asset
            pal_at = [pal_at[src['names'].index(pf.split('/')[1])]]
            p, pals = pal_at[0], [f'{label}_pal']
        out[name] = dict(dir=d.get('dir', 'ui'), label=label, tiles=parts, sizes=sizes, size=max(sizes),
                         width=d['width'], palettes=p, pal_at=pal_at, own_palettes=not pf and 'view_palettes' not in d, pal_labels=pals,
                         image=f'{base}/sheet' if group else base,
                         layout=int(d['layout'], 16) if 'layout' in d else None, group=group,
                         trim=bool(d.get('trim')), draw_by_layout=bool(d.get('draw_by_layout')),
                         palette_tiles=d.get('palette_tiles', {}), run=d.get('run'))
    return out


def palette_runs(d: dict) -> list:
    """Indices of each run of adjacent palettes (one <asset>_palettes[_<k>].S each)."""
    runs = []
    for i, a in enumerate(d['pal_at']):
        if runs and a == d['pal_at'][runs[-1][-1]] + 32:
            runs[-1].append(i)
        else:
            runs.append([i])
    return runs


def ld_objects() -> list:
    """[(file offset, object, part, run spec)] of every generated object (gxda.ldruns):
    parts "tiles" (<asset>_tiles, or <asset> for a table group), "palettes",
    "palettes_<k>" and "layout"."""
    out = []
    for asset, d in load().items():
        base = f'c/{d["dir"]}/{asset}'
        if d['group']:
            out.append((d['group']['layouts_table'], base, 'tiles', d['run']))
        else:
            out.append((d['tiles'][0], f'{base}_tiles', 'tiles', d['run']))
        if d['own_palettes']:
            for k, run in enumerate(palette_runs(d)):
                sfx = f'_{k}' if k else ''
                out.append((d['pal_at'][run[0]], f'{base}_palettes{sfx}', f'palettes{sfx}', d['run']))
        if d['layout'] is not None:
            out.append((d['layout'], f'{base}_layout', 'layout', d['run']))
    return out


def full_size(image: str, region=None) -> tuple[int, int]:
    """Pixel size of a sheet image before trimming (see "trim")."""
    d = next(d for d in load(region).values() if d['image'] == image)
    row = 32 * d['width']
    return 8 * d['width'] * len(d['tiles']), -(-d['size'] // row) * 8 * len(d['pal_labels'])


def _group(d: dict, region=None) -> dict:
    """A table pair: "layouts_table" (null, then one layout pointer per
    entry, followed by the layouts) and "tiles_table" (null, then each
    layout's tile pointer, followed by one shared tile block).  Each tile
    pointer is a row offset into the block; the block ends after the last
    row any layout draws."""
    from gxda import sprites
    lt, tt = int(d['layouts_table'], 16), int(d['tiles_table'], 16)

    def read(off, size):
        return rom.read_region(region, off, size) if region else rom.read(off, size)

    def ptrs(table):
        first = struct.unpack('<I', read(table + 4, 4))[0] - paths.ROM_BASE
        n = (first - table) // 4 - 1
        return [p - paths.ROM_BASE for p in struct.unpack(f'<{n}I', read(table + 4, 4 * n))]
    lays, tiles = ptrs(lt), ptrs(tt)
    assert len(lays) == len(tiles), f'{lt:#x}: {len(lays)} layouts, {len(tiles)} tile pointers'
    row, start = 32 * d['width'], tiles[0]
    end, out = start, []
    for lp, tp in zip(lays, tiles):
        assert (tp - start) % row == 0 and tp >= start, f'tile pointer {tp:#x} not on a row of {start:#x}'
        lay = sprites.parse(lp, region=region)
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
    """4bpp sheet from the stacked image.  Each tile is taken from the copies
    that draw it (any non-zero pixel), which must all draw the same pixels in
    their own palette; a tile no copy draws is blank."""
    k = len(tiles8) // n
    out = bytearray(k)
    for t in range(0, k, 64):
        pixels = None
        for i in range(n):
            tile = tiles8[i * k + t:i * k + t + 64]
            if not any(v & 15 for v in tile):
                continue
            if any(v >> 4 != i for v in tile if v & 15):
                raise SystemExit(f'{where}: tile {t // 64} of copy {i} uses colors outside palette {i} '
                                 f'({16 * i}-{16 * i + 15})')
            plain = bytes(v & 15 for v in tile)
            if pixels is not None and plain != pixels:
                raise SystemExit(f'{where}: tile {t // 64} differs between the copies that draw it')
            pixels = plain
        out[t:t + 64] = pixels or bytes(64)
    return bytes(out[j] | out[j + 1] << 4 for j in range(0, k, 2))


def layout_palettes(d: dict, region=None) -> dict:
    """(tile column, row) -> palettes the sprite layouts draw that sheet tile
    with (pieces without their own palette use palette 0)."""
    from gxda import sprites
    lays = ([(d['layout'], 0)] if d['layout'] is not None else []) + \
        [(g['layout'], g['row']) for g in (d['group']['layouts'] if d['group'] else [])]
    use = {}
    for off, rows in lays:
        for f in shift_rows(sprites.parse(off, region=region), rows)['frames']:
            for o in f:
                w, h = (int(v) // 8 for v in o['size'].split('x'))
                for dy in range(h):
                    for dx in range(w):
                        use.setdefault((o['tile'][0] + dx, o['tile'][1] + dy), set()).add(o.get('pal', 0))
    return use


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
