#!/usr/bin/env python3
"""Extract the location backgrounds (layout in gxda/location_bgs.py) into
gitignored src/png/location_backgrounds/: one composed scene PNG + JSON
sidecar (gxda.scenes format; tile 0 is the blank VRAM tile the tiles are
drawn after) per distinct tiles/palette/map set, named
"<Area> (<Location>) [<Period>]", or without the period when all three
periods share it (an image used by several locations is named after the
last); plus layout.json (which image each location/period
uses, record order, blob order).  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import location_bgs as lb, locations, paths, rom, scenes  # noqa: E402


def scene(t: int, p: int, m: int) -> dict:
    region = rom.current_region()
    n = struct.unpack('<I', rom.read_region(region, t, 4))[0] // 32
    tiles = [bytes(32)] + [rom.read_region(region, t + 4 + 32 * i, 32) for i in range(n)]
    n_pal = lb.blob_size('palette', p) // 2
    pal = list(struct.unpack(f'<{n_pal}H', rom.read_region(region, p, 2 * n_pal)))
    assert struct.unpack('<I', rom.read_region(region, m, 4))[0] == 0x800
    cells = struct.unpack('<1024H', rom.read_region(region, m + 4, 0x800))
    pairs = [[(c // 32) << 8 | c % 32, d] for c, d in enumerate(cells)]
    return {'pal': pal, 'tiles': tiles, 'pairs': pairs}


def layout() -> dict:
    rows = locations.load()
    sets = []
    for rec in lb.records():
        b = lb.blobs(rec)
        sets.append([tuple(b[k][p] for k in lb.KINDS) for p in range(3)])
    # an image shared by several locations is named after the last one
    # (location 0 is a placeholder reusing the Harbor)
    owner = {}
    for row, per in reversed(list(zip(rows, sets))):
        for p, s in enumerate(per):
            if s not in owner:
                owner[s] = row['display_name'] if len(set(per)) == 1 else \
                    row['asset_name'][locations.PERIODS[p]]
    images = {owner[s]: s for per in sets for s in per}
    uses = [[owner[s] for s in per] for per in sets]
    recs = sorted(set(lb.records()))
    order = [lb.records().index(r) for r in recs]
    kind_of = {off: (name, k) for name, s in images.items() for k, off in zip(lb.KINDS, s)}
    return {'images': {n: list(s) for n, s in images.items()},
            'uses': uses, 'record_order': order,
            'blob_order': [list(kind_of[o]) for o in sorted(kind_of)]}


def main() -> int:
    force = '--force' in sys.argv
    if os.path.exists(lb.LAYOUT) and not force:
        return 0
    os.makedirs(lb.DIR, exist_ok=True)
    lay = layout()
    for name, (t, p, m) in lay.pop('images').items():
        side = scenes.export(scene(t, p, m), os.path.join(lb.DIR, name + '.png'))
        with open(os.path.join(lb.DIR, name + '.json'), 'w', encoding='utf-8') as f:
            json.dump(side, f, separators=(',', ':'))
    with open(lb.LAYOUT, 'w', encoding='utf-8') as f:
        json.dump(lay, f, ensure_ascii=False, indent=1)
    print(f'Extracted location backgrounds -> {lb.DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
