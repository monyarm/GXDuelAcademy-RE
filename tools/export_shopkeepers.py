#!/usr/bin/env python3
"""Extract shopkeeper art (src/data/shop.json "shopkeepers") into
src/png/shopkeepers/<key>.png + .json (gitignored): one image per
shopkeeper with the body on the left and the face expression sheet on the
right, in the body's palette (gxda.scenes).  Each export is checked to
rebuild byte-exactly.  Existing outputs are kept unless --force."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from export_scenes import pack  # noqa: E402
from gxda import paths, region_offsets, rom, scenes, shop  # noqa: E402

DIR = os.path.join(paths.PNG_DIR, 'shopkeepers')


def main() -> int:
    force = '--force' in sys.argv
    os.makedirs(DIR, exist_ok=True)
    n = 0
    region = rom.current_region()
    offs = region_offsets.offsets_for(region)
    for k in shop.shopkeepers():
        base = os.path.join(DIR, k['key'])
        if not force and os.path.exists(base + '.png') and os.path.exists(base + '.json'):
            continue
        off = offs.map_offset(int(k['art'], 16))
        side = scenes.export_shopkeeper(off, base + '.png', region)
        with open(base + '.json', 'w') as f:
            json.dump(side, f, separators=(',', ':'))
        body, face = scenes.rebuild_shopkeeper(base + '.png', side)
        size = scenes.parse(off, region=region)['size']
        assert pack(*body) + face == rom.read_region(region, off, size + len(face)), k['key']
        n += 1
    print(f'Extracted {n} shopkeeper images -> {DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
