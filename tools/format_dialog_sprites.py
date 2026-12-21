#!/usr/bin/env python3
"""Generate tmp/generated/dialog_sprites.S (all tables, tile blocks,
palettes and layouts of the character dialog sprites, in ROM order) from
src/png/dialog_sprites/ (tools/gxda/dialog_sprites.py).  A tile block shared
by several images must be drawn identically in all of them."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import asmout, cdata, paths, dialog_sprites as ds, sprites  # noqa: E402

GFX = os.path.join(paths.ROOT, 'tmp', 'gfx', 'dialog_sprites')
P = 'dialog_sprite'


def main() -> int:
    d = ds.load()
    # tile blocks: bytes from every image that contains them
    blocks, label = {}, {}
    for im in ds.images(d):
        data = open(os.path.join(GFX, im['stem'] + '.8bpp'), 'rb').read()
        for off, part, name in ((im['body'], data[:ds.BODY], 'body'), (im['face'], data[ds.BODY:], 'face')):
            tag = im['stem'].replace('/', '_') + ('' if name == 'face' else f'_{name}')
            if off in blocks and blocks[off][0] != part:
                sys.exit(f'src/png/dialog_sprites/{im["stem"]}.png: {name} differs from '
                         f'{blocks[off][1]}.png (shared tile block)')
            blocks.setdefault(off, (part, im['stem']))
            label.setdefault(off, f'{P}_{tag}')
    lay_label = {lf['layout']: f'{P}_' + lf['stem'].replace('/', '_') for lf in ds.layout_files(d)}
    set_label = {t: f'{P}_set_{n}' for t, n in d['names'].items()}
    pal_label = {p: f'{P}_pal_{n}' for p, n in d['pal_names'].items()}
    expr_label = {a: f'{P}_expressions_{i}' for i, a in enumerate(sorted(d['exprs']))}
    list_label = {b: f'{P}_parts_{i}' for i, b in enumerate(sorted(d['lists']))}

    cd = cdata.CData()
    labels = [set_label[c['tiles']] for c in d['chars']]
    cd.label(f'{P}_tiles_table').expr_words(
        [f'(u32){x}' for x in labels], labels)
    for t in sorted(d['sets']):
        labels = [label[b] for b in d['sets'][t]]
        cd.label(set_label[t]).expr_words(
            [f'(u32){x}' for x in labels], labels)
    for off in sorted(blocks):
        name = f'{label[off]}.bin'
        with open(os.path.join(GFX, name), 'wb') as f:
            f.write(blocks[off][0])
        cd.label(label[off]).bytes(blocks[off][0])
    labels = [pal_label[c['pal']] for c in d['chars']]
    cd.label(f'{P}_palettes_table').expr_words(
        [f'(u32){x}' for x in labels], labels)
    for off in sorted(d['pal_names']):
        with open(os.path.join(GFX, 'palettes', d['pal_names'][off] + '.gbapal'), 'rb') as f:
            pal = f.read()[:ds.PAL_SIZE]
        cd.label(pal_label[off]).bytes(pal)
    labels = [expr_label[c['layouts']] for c in d['chars']]
    cd.label(f'{P}_layouts_table').expr_words(
        [f'(u32){x}' for x in labels], labels)
    for a in sorted(d['exprs']):
        labels = [list_label[b] for b in d['exprs'][a]]
        cd.label(expr_label[a]).expr_words(
            [f'(u32){x}' for x in labels], labels)
    for b in sorted(d['lists']):
        labels = [lay_label[x] for x in d['lists'][b]]
        cd.label(list_label[b]).expr_words(
            [f'(u32){x}' for x in labels], labels)
    stems = {lf['layout']: lf['stem'] for lf in ds.layout_files(d)}
    for off in sorted(stems):
        base = os.path.join(paths.PNG_DIR, 'dialog_sprites', stems[off])
        lay = sprites.from_darkfunction(open(base + '.sprites').read(), open(base + '.anim').read())
        cd.append(sprites.to_cdata(lay_label[off], lay))
    asmout.write_file(paths.generated('c_src/dialog_sprites.c'),
                      cd.render('format_dialog_sprites.py'))
    print(f'Generated dialog_sprites.c ({len(d["chars"])} characters, {len(blocks)} tile blocks)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
