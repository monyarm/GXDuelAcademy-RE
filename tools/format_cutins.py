#!/usr/bin/env python3
"""Generate tmp/generated/cutins.c (tables, tile blocks, palettes and
layouts of the duel cut-ins, in ROM order) from src/png/cutins/
(tools/gxda/cutins.py)."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import asmout, cdata, cutins, paths, sprites  # noqa: E402

GFX = os.path.join(paths.ROOT, 'tmp', 'gfx', 'cutins')


def main() -> int:
    cs = cutins.load()
    cd = cdata.CData()
    labels = [f'cutin_{c["stem"]}_tiles' for c in cs]
    cd.label('cutin_tiles_table').expr_words(
        ['0'] + [f'(u32){x}' for x in labels], labels)
    for c in cs:
        labels = [f'cutin_{c["stem"]}_tiles_{k}' for k in range(cutins.BLOCKS)]
        cd.label(f'cutin_{c["stem"]}_tiles').expr_words(
            [f'(u32){x}' for x in labels], labels)
    for c in cs:
        blocks = cutins.split(open(os.path.join(GFX, c['stem'] + '.8bpp'), 'rb').read())
        for k, b in enumerate(blocks):
            with open(os.path.join(GFX, f'{c["stem"]}_{k}.8bpp'), 'wb') as f:
                f.write(b)
            cd.label(f'cutin_{c["stem"]}_tiles_{k}').bytes(b)
    labels = [f'cutin_{c["stem"]}_pal' for c in cs]
    cd.label('cutin_palettes_table').expr_words(
        ['0'] + [f'(u32){x}' for x in labels], labels)
    for c in cs:
        with open(os.path.join(GFX, c['stem'] + '.gbapal'), 'rb') as f:
            pal = f.read()[:cutins.PAL_SIZE]
        cd.label(f'cutin_{c["stem"]}_pal').bytes(pal)
    labels = [f'cutin_{c["stem"]}_layouts' for c in cs]
    cd.label('cutin_layouts_table').expr_words(
        ['0'] + [f'(u32){x}' for x in labels], labels)
    for c in cs:
        labels = [f'cutin_{c["stem"]}_layout_{k}' for k in range(cutins.BLOCKS)]
        cd.label(f'cutin_{c["stem"]}_layouts').expr_words(
            [f'(u32){x}' for x in labels], labels)
    for c in cs:
        for k in range(cutins.BLOCKS):
            base = os.path.join(paths.PNG_DIR, 'cutins', f'{c["stem"]}_{k}')
            lay = sprites.from_darkfunction(open(base + '.sprites').read(), open(base + '.anim').read())
            cd.append(sprites.to_cdata(f'cutin_{c["stem"]}_layout_{k}',
                                       cutins.shift_cols(lay, -16 * k)))
    asmout.write_file(paths.generated('c_src/cutins.c'),
                      cd.render('format_cutins.py'))
    print(f'Generated cutins.c ({len(cs)} cut-ins)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
