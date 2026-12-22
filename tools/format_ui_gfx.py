#!/usr/bin/env python3
"""Generate tmp/generated/<dir>/<asset>_tiles.S, <asset>_palettes.S and
<asset>_layout.S (or <asset>.S for a table group) from the derived bins of
the src/png/<dir> sheets (src/data/ui_gfx.jsonc) and their darkFunction
layouts.  Every stacked copy of a sheet must draw the same pixels in its
own palette.

With --region <region>, use the differing region PNGs under
src/png/regions/<region>/ (already converted to tmp/gfx/regions/<region>)
and write the generated sources under tmp/generated/regions/<region>/."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import cdata, ldruns, paths, sprites, ui_gfx  # noqa: E402


def layout(base: str) -> dict:
    return sprites.from_darkfunction(open(base + '.sprites').read(), open(base + '.anim').read())


def write_c(root: str, rel: str, cd) -> None:
    text = cd.render('format_ui_gfx.py')
    path = os.path.join(root, rel + '.c')
    os.makedirs(os.path.dirname(path), exist_ok=True)
    if not os.path.exists(path) or open(path).read() != text:
        with open(path, 'w') as f:
            f.write(text)


def main() -> int:
    region = sys.argv[sys.argv.index('--region') + 1] if '--region' in sys.argv else None
    sub = os.path.join('regions', region) if region else ''
    out_root = os.path.join(paths.GENERATED_DIR, sub, 'c_src')
    gfx = os.path.join(paths.ROOT, 'tmp', 'gfx', sub)
    png_root = os.path.join(paths.PNG_DIR, sub)

    def layout_base(rel: str) -> str:
        """A region's own layout where it has one."""
        own = os.path.join(png_root, rel)
        return own if os.path.exists(own + '.sprites') else os.path.join(paths.PNG_DIR, rel)

    for asset, d in ui_gfx.load(region).items():
        img = d['image']
        region_png = os.path.join(png_root, img + '.png')
        if region and not os.path.exists(region_png):
            continue
        tiles = ui_gfx.unstack(open(os.path.join(gfx, img + '.8bpp'), 'rb').read(), len(d['pal_labels']),
                               f'src/png/{img}.png')
        parts = ui_gfx.split(d, tiles)
        for k, part in enumerate(parts):
            name = f'{img}_part{k + 1}.4bpp'
            dest = os.path.join(gfx, name)
            os.makedirs(os.path.dirname(dest), exist_ok=True)
            with open(dest, 'wb') as f:
                f.write(part)
        if d['group']:      # layouts table + layouts + tiles table + tile block
            g, lab = d['group'], d['label']
            cd = cdata.CData()
            layout_labels = [f'{lab}_{i}_layout' for i in range(1, len(g['layouts']) + 1)]
            cd.label(f'{lab}_layouts_table').expr_words(
                ['0'] + [f'(u32){x}' for x in layout_labels], layout_labels)
            for i, e in enumerate(g['layouts'], 1):
                lay = layout(layout_base(os.path.join(d['dir'], asset, str(i))))
                cd.append(sprites.to_cdata(f'{lab}_{i}_layout',
                                           ui_gfx.shift_rows(lay, -e['row'])))
            tile_exprs = ['0'] + [f'(u32){lab} + 0x{e["row"] * 32 * d["width"]:X}'
                                  for e in g['layouts']]
            cd.label(f'{lab}_tiles_table').expr_words(tile_exprs, [lab])
            for k, part in enumerate(parts):
                cd.label(d['label'] + (f'_part{k + 1}' if k else '')).bytes(part)
            write_c(out_root, f'{d["dir"]}/{asset}', cd)
        else:
            cd = cdata.CData()
            for k, part in enumerate(parts):
                cd.label(d['label'] + (f'_part{k + 1}' if k else '')).bytes(part)
            write_c(out_root, f'{d["dir"]}/{asset}_tiles', cd)
        if d['own_palettes']:   # one file per run of adjacent palettes
            with open(os.path.join(gfx, img + '.gbapal'), 'rb') as f:
                pal_data = f.read()
            for k, run in enumerate(ui_gfx.palette_runs(d)):
                sfx = f'_{k}' if k else ''
                cd = cdata.CData()
                for i in run:
                    cd.label(d['pal_labels'][i]).bytes(pal_data[32 * i:32 * i + 32])
                write_c(out_root, f'{d["dir"]}/{asset}_palettes{sfx}', cd)
        if d['layout'] is not None:
            cd = sprites.to_cdata(d['label'] + '_layout', layout(layout_base(os.path.join(d['dir'], asset))))
            write_c(out_root, f'{d["dir"]}/{asset}_layout', cd)
    if not region:
        ldruns.write('ui_gfx')
    print(f'Generated ui sources -> {out_root}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
