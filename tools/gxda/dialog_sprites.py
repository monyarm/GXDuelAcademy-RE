"""Character dialog sprites (_F_08001518 / F_08001B44 / F_08001C78): per
character an 8bpp body block plus face blocks, a 112-color palette and
sprite layouts per expression (body + eye/mouth frames).  The widest few
may be duel cut-ins rather than dialog sprites (not confirmed yet).

ROM layout (file offsets), one contiguous region, everything shared
between characters through pointers:
  TILES     36 pointers -> tile sets of 12 block pointers:
            [0] body (9 rows of 16 8bpp tiles), [1..5] faces (6 rows),
            [6] alternate body, [7..11] alternate faces;
            then the blocks.  A face is loaded under the body (rows 9-14).
  PALETTES  36 pointers -> 224-byte palettes (pixel v = color v)
  LAYOUTS   36 pointers -> 6 expressions -> 3 layout pointers -> layouts
Characters are characters.json ids in table order.
"""

import struct

from gxda import characters, paths, region_offsets, rom, slug, sprites

TILES, PALETTES, LAYOUTS = 0x60BA48, 0x798018, 0x799A08
SET_SIZE, EXPRESSIONS, PARTS = 12, 6, 3
BODY, FACE = 0x2400, 0x1800
PAL_SIZE = 224
ROW = 64 * 16           # bytes per row of 16 8bpp tiles
ALT = 6                 # alternate body/faces start at entry 6


def _region_offs():
    region = rom.current_region()
    return region, region_offsets.offsets_for(region)


def _ptrs(at: int, n: int) -> list[int]:
    region, _ = _region_offs()
    return [p - paths.ROM_BASE for p in struct.unpack(f'<{n}I', rom.read_region(region, at, 4 * n))]


def count() -> int:
    """Table length: entries up to the first thing the table points at."""
    region, offs = _region_offs()
    lays = offs.map_offset(LAYOUTS)
    n, first = 0, None
    while first is None or lays + 4 * n < first:
        p = _ptrs(lays + 4 * n, 1)[0]
        first = p if first is None else min(first, p)
        n += 1
    return n


def load() -> dict:
    """Everything as file offsets: chars [dict(tiles, pal, layouts)],
    sets {offset: [12 block offsets]}, exprs {offset: [6 list offsets]},
    lists {offset: [3 layout offsets]}, names {set offset: stem},
    pal_names {palette offset: stem}, end."""
    n = count()
    _, offs = _region_offs()
    tiles, pals, lays = (_ptrs(offs.map_offset(o), n) for o in (TILES, PALETTES, LAYOUTS))
    chars = characters.load()
    stems = slug.unique_slugs([chars[c].get('names', {}).get('en') or chars[c].get('portrait') or f'portrait_{c}'
                               for c in range(n)], strip_escapes=True, fallback='portrait')
    sets = {t: _ptrs(t, SET_SIZE) for t in tiles}
    exprs = {a: _ptrs(a, EXPRESSIONS) for a in lays}
    lists = {b: _ptrs(b, PARTS) for e in exprs.values() for b in e}
    names, pal_names = {}, {}
    for c in range(n):
        names.setdefault(tiles[c], stems[c])
        pal_names.setdefault(pals[c], stems[c])
    used = {x for v in lists.values() for x in v}
    # walk the layouts in ROM order: some between them are not in any list
    order, at, last = [], min(used), max(used)
    while at <= last:
        order.append(at)
        at += sprites.parse(at)['size']
    assert used <= set(order), 'layout chain broken'
    return dict(chars=[dict(tiles=t, pal=p, layouts=l) for t, p, l in zip(tiles, pals, lays)],
                sets=sets, exprs=exprs, lists=lists, names=names, pal_names=pal_names,
                layouts=order, end=at)


def images(d: dict) -> list[dict]:
    """Editable images: per tile set and face entry k (1..5, 7..11) the body
    it goes under plus that face, 15 rows; palette of the set's first
    character."""
    pal_of = {}
    for ch in d['chars']:
        pal_of.setdefault(ch['tiles'], ch['pal'])
    out = []
    for t, e in d['sets'].items():
        for k in range(1, SET_SIZE):
            if k == ALT:
                continue
            body = e[ALT if k > ALT else 0]
            out.append(dict(stem=f'{d["names"][t]}/{k}', body=body, face=e[k], pal=pal_of[t]))
    return out


def layout_files(d: dict) -> list[dict]:
    """One darkFunction layout per unique layout: drawn on the image of the
    first (character, expression) using it."""
    seen, stems, out = set(), set(), []
    for ch in d['chars']:
        for a, lst in enumerate(d['exprs'][ch['layouts']]):
            for b, lay in enumerate(d['lists'][lst]):
                if lay in seen:
                    continue
                seen.add(lay)
                stem = base = f'{d["names"][ch["tiles"]]}/layout_{a}_{b}'
                k = 2
                while stem in stems:
                    stem, k = f'{base}_{k}', k + 1
                stems.add(stem)
                # expression 0 loads entry 0 (the body) as its face: show face 1
                out.append(dict(layout=lay, stem=stem, image=f'{a or 1}.png'))
    # unused layouts: next to the layout before them in ROM order
    by_off = {lf['layout']: lf for lf in out}
    for prev, lay in zip(d['layouts'], d['layouts'][1:]):
        if lay not in by_off:
            p = by_off[prev]
            by_off[lay] = dict(layout=lay, stem=f'{p["stem"].rsplit("/", 1)[0]}/unused_{lay:07X}',
                               image=p['image'])
            out.append(by_off[lay])
    return out
