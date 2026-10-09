#!/usr/bin/env python3
"""Extract tiled scenes from original.gba into src/png/scenes/ (gitignored).

Per scene (named by file offset, see src/data/scenes.jsonc):
  <off>.png / .bitcorr  4bpp tile sheet, tiles in ROM order; the PNG
                        palette is the scene's first 16 colors (preview
                        only, the build reads the palette from the JSON)
  <off>.json            {"pal": [BGR555 words], "pairs": [[src, dst], ...]}
The rebuild packs tiles, palette and map back verbatim; no tile dedup or
map synthesis is involved.  Existing outputs are never overwritten
unless --force is passed.
"""

import json
import os
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, scenes  # noqa: E402

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def extract(force: bool = False) -> int:
    out_dir = os.path.join(paths.PNG_DIR, scenes.PNG_SUBDIR)
    os.makedirs(out_dir, exist_ok=True)
    n = 0
    for off in scenes.load():
        base = os.path.join(out_dir, scenes.stem(off))
        if not force and all(os.path.exists(base + e) for e in ('.png', '.bitcorr', '.json')):
            continue
        s = scenes.parse(off)
        with open(base + '.bin', 'wb') as f:
            f.write(s['tiles'])
        with open(base + '.gbapal', 'wb') as f:
            f.write(struct.pack(f'<{min(16, len(s["pal"]))}H', *s['pal'][:16]))
        # bintopng shells out to tools/gencorrection.py: run from the root.
        subprocess.run([BINTOPNG, base + '.bin', str(scenes.sheet_width(len(s['tiles']) // 32)), '4'],
                       cwd=paths.ROOT, check=True)
        os.unlink(base + '.bin')
        os.unlink(base + '.gbapal')
        with open(base + '.json', 'w') as f:
            json.dump({'pal': s['pal'], 'pairs': s['pairs']}, f, separators=(',', ':'))
        n += 1
    return n


def main() -> int:
    n = extract(force='--force' in sys.argv)
    print(f'Extracted {n} scenes -> src/png/{scenes.PNG_SUBDIR}/')
    return 0


if __name__ == '__main__':
    sys.exit(main())
