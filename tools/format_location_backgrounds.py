#!/usr/bin/env python3
"""Generate location_backgrounds.S (file 0x12A45D0..0x13E9130) from
src/png/location_backgrounds/ (PNG + sidecar per image, layout.json),
with the blobs written to tmp/gfx/location_backgrounds/; layout in
gxda/location_bgs.py."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, location_bgs as lb, paths, scenes  # noqa: E402
from gxda.slug import slugify  # noqa: E402

import export_location_backgrounds  # noqa: E402

GFX = os.path.join(paths.ROOT, 'tmp', 'gfx')


def image_blobs(name: str) -> dict:
    with open(os.path.join(lb.DIR, name + '.json'), encoding='utf-8') as f:
        side = json.load(f)
    pal, tiles, pairs = scenes.rebuild(os.path.join(lb.DIR, name + '.png'), side)
    tiles = tiles[32:]                      # drop the blank VRAM tile 0
    cells = [0] * 1024
    for src, dst in pairs:
        cells[(src >> 8) * 32 + (src & 0xFF)] = dst
    return {'tiles': struct.pack('<I', len(tiles)) + tiles,
            'palette': struct.pack(f'<{len(pal)}H', *pal),
            'map': struct.pack('<I', 0x800) + struct.pack('<1024H', *cells)}


def main() -> int:
    export_location_backgrounds.main()      # re-extract if missing
    with open(lb.LAYOUT, encoding='utf-8') as f:
        lay = json.load(f)
    slug = {n: slugify(n) for u in lay['uses'] for n in u}
    rec_label = {}
    for i in lay['record_order']:
        rec_label.setdefault(tuple(lay['uses'][i]), f'location_bg_record_{len(rec_label)}')
    w = asmout.Writer().raw(asmout.header('format_location_backgrounds.py'))
    for k, off in zip(lb.KINDS, (0, 12, 24)):
        w.label(f'location_bg_{k}_table').words(
            [f'{rec_label[tuple(u)]} + {off}' for u in lay['uses']])
    for i in lay['record_order']:
        uses = lay['uses'][i]
        w.label(rec_label[tuple(uses)]).words(
            [f'location_bg_{slug[n]}_{k}' for k in lb.KINDS for n in uses])
    data = {}
    for name, kind in lay['blob_order']:
        if name not in data:
            data[name] = image_blobs(name)
        rel = f'location_backgrounds/{slug[name]}.{kind}.bin'
        os.makedirs(os.path.join(GFX, 'location_backgrounds'), exist_ok=True)
        with open(os.path.join(GFX, rel), 'wb') as f:
            f.write(data[name][kind])
        w.balign(16).label(f'location_bg_{slug[name]}_{kind}').raw(f'    .incbin "{rel}"')
    asmout.write_file(paths.generated('location_backgrounds.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())
