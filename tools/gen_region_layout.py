#!/usr/bin/env python3
"""Generate a compact region layout manifest.

The manifest is the mapping from the canonical US file offsets to a region's
file offsets.  It is derived from the US and region linker maps (the region
build already verified byte-identical) and committed for each non-US region,
so region-only checkouts can extract and build without a US ROM or US build.

The map is a sorted list of [us_start, us_end, region_start] segments: a US
offset inside a segment maps to region_start + (offset - us_start).  Empty
segments mean the region layout is identical to US.
"""

import argparse
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

MAP_LINE = re.compile(r'^\s*\.rom\s+(0x[0-9a-fA-F]+)\s+(0x[0-9a-fA-F]+)\s+(\S+)$')


def objects(map_path: str):
    out = []
    with open(map_path, encoding='utf-8', errors='ignore') as f:
        for line in f:
            m = MAP_LINE.match(line)
            if not m:
                continue
            path = m.group(3)
            if not path.startswith('tmp/'):
                continue
            m2 = re.match(r'^tmp/region_obj/[^/]+/(.*)$', path)
            if m2:
                path = 'tmp/obj/' + m2.group(1)
            out.append((int(m.group(1), 16) - paths.ROM_BASE,
                        int(m.group(2), 16), path))
    return out


def segments(us, rg):
    if len(us) != len(rg):
        raise SystemExit(f'object count differs: US {len(us)} vs region {len(rg)}')
    for i, (a, b) in enumerate(zip(us, rg)):
        if a[2] != b[2]:
            raise SystemExit(f'object order differs at {i}: {a[2]} vs {b[2]}')
    raw = []
    for (us_start, us_size, _), (rg_start, rg_size, _) in zip(us, rg):
        if not raw or us_start > raw[-1][1] or (raw[-1][1] == us_start and raw[-1][2] + (us_start - raw[-1][0]) != rg_start):
            # object segment (may start right after previous non-contiguous segment)
            raw.append([us_start, us_start + us_size, rg_start])
        else:
            # extend previous segment only if the mapping is still linear through the object
            prev = raw[-1]
            if prev[2] + (us_start - prev[0]) != rg_start:
                raw.append([us_start, us_start + us_size, rg_start])
            else:
                prev[1] = max(prev[1], us_start + us_size)
        # gap between this object and the next is mapped linearly from its region end
        us_end = us_start + us_size
        rg_end = rg_start + rg_size
        # find next us start
        # handled below after loop? add placeholder gap now if next us_start > us_end known later
    # rebuild with explicit gap segments
    out = []
    for i, ((us_start, us_size, _), (rg_start, rg_size, _)) in enumerate(zip(us, rg)):
        us_end = us_start + us_size
        rg_end = rg_start + rg_size
        if out and out[-1][1] == us_start and out[-1][2] + (us_start - out[-1][0]) == rg_start:
            out[-1][1] = us_end
        else:
            out.append([us_start, us_end, rg_start])
        if i + 1 < len(us):
            next_us = us[i + 1][0]
            if next_us > us_end:
                # gap segment maps to the region bytes after this object
                out.append([us_end, next_us, rg_end])
    # merge adjacent segments with same linear formula
    merged = []
    for s in out:
        if merged and merged[-1][1] == s[0] and merged[-1][2] + (s[0] - merged[-1][0]) == s[2]:
            merged[-1][1] = s[1]
        else:
            merged.append(s)
    sizes = {}
    for (us_start, us_size, _), (_, rg_size, _) in zip(us, rg):
        if rg_size != us_size:
            sizes[hex(us_start)] = rg_size
    if len(merged) == 1 and merged[0][0] == 0 and merged[0][2] == 0:
        merged = []
    return merged, sizes


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('region')
    ap.add_argument('--us-map', default=os.path.join(paths.ROOT, 'tmp', 'rebuilt_us.map'))
    ap.add_argument('--region-map', default=None)
    ap.add_argument('--out', default=None)
    args = ap.parse_args()
    region_map = args.region_map or os.path.join(paths.ROOT, 'tmp', f'rebuilt_{args.region}.map')
    out = args.out or os.path.join(paths.DATA_DIR, 'regions', args.region, 'layout.json')
    us, rg = objects(args.us_map), objects(region_map)
    segs, sizes = segments(us, rg)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        json.dump({'format': 1, 'region': args.region, 'segments': segs, 'sizes': sizes}, f, indent=1)
        f.write('\n')
    print(f'Wrote {out}: {len(segs)} segments, {len(sizes)} resized objects ({len(us)} objects)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
