#!/usr/bin/env python3
"""Generate tmp/generated/shopkeepers/<key>.S (body scene + face overlay)
from src/png/shopkeepers/<key>.png + .json (src/data/shop.json)."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from format_scenes import frame_cdata  # noqa: E402
from gxda import asmout, cdata, paths, scenes, shop  # noqa: E402

PNG_DIR = os.path.join(paths.PNG_DIR, 'shopkeepers')
OUT_DIR = os.path.join(paths.GENERATED_DIR, 'c_src', 'shopkeepers')
BIN_DIR = os.path.join(paths.ROOT, 'tmp', 'gfx', 'shopkeepers')


def main() -> int:
    os.makedirs(OUT_DIR, exist_ok=True)
    os.makedirs(BIN_DIR, exist_ok=True)
    for k in shop.shopkeepers():
        key = k['key']
        base = os.path.join(PNG_DIR, key)
        body, face = scenes.rebuild_shopkeeper(base + '.png', json.load(open(base + '.json')))
        w, h = face[0], face[1]
        with open(os.path.join(BIN_DIR, f'{key}_face.4bpp'), 'wb') as f:
            f.write(face[2 + w * h:])
        cd = frame_cdata(f'shopkeeper_{key}_body', f'shopkeepers/{key}_body', body)
        cd.label(f'shopkeeper_{key}_face').bytes(face)
        asmout.write_file(paths.generated(f'c_src/shopkeepers/{key}.c'),
                          cd.render('format_shopkeepers.py'))
    print(f'Generated shopkeeper sources -> {OUT_DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
