"""Map canonical US ROM file offsets to a region's layout.

Each non-US region has a committed layout manifest under
src/data/regions/<region>/layout.json (tools/gen_region_layout.py): a sorted
list of [us_start, us_end, region_start] segments mapping a US offset to
region_start + (offset - us_start).  Empty segments mean the region layout is
identical to US.  This keeps region-only checkouts independent of a US ROM or
US build output; the manifest is derived once from the verified region build.
"""

import bisect
import json
import os

from gxda import paths

_CACHE = {}


class RegionOffsets:
    def __init__(self, region: str):
        self.region = region
        self.segments = []
        self.sizes = {}
        self.identity = True
        self.starts = []
        if region in (None, 'us'):
            return
        path = os.path.join(paths.DATA_DIR, 'regions', region, 'layout.json')
        if not os.path.exists(path):
            raise ValueError(f'no layout manifest for region {region!r}: {path}')
        with open(path, encoding='utf-8') as f:
            data = json.load(f)
        self.segments = data.get('segments', [])
        self.sizes = {int(k, 16): int(v) for k, v in data.get('sizes', {}).items()}
        self.starts = [int(s[0]) for s in self.segments]
        self.identity = not self.segments and not self.sizes

    def map_offset(self, us_off: int) -> int:
        us_off = int(us_off)
        if self.identity:
            return us_off
        idx = bisect.bisect_right(self.starts, us_off) - 1
        if idx < 0:
            idx = 0
        start, end, region_start = self.segments[idx]
        return int(region_start) + (us_off - int(start))

    def unmap_offset(self, region_off: int) -> int:
        """Inverse of map_offset: region file offset -> canonical US offset."""
        region_off = int(region_off)
        if self.identity:
            return region_off
        for start, end, region_start in self.segments:
            rs, re, = int(region_start), int(region_start) + (int(end) - int(start))
            if rs <= region_off < re:
                return int(start) + (region_off - rs)
        # gaps: pick the segment whose region range is closest below
        best = None
        for start, end, region_start in self.segments:
            rs = int(region_start)
            if rs <= region_off and (best is None or rs > best[0]):
                best = (rs, int(start), int(end))
        if best is not None:
            rs, start, end = best
            return start + min(region_off - rs, end - start)
        raise ValueError(f'region offset 0x{region_off:X} is not in the layout manifest')

    def object_size(self, us_start: int, us_size: int) -> int:
        us_start = int(us_start)
        if us_start in self.sizes:
            return self.sizes[us_start]
        return us_size


def offsets_for(region) -> RegionOffsets:
    key = region or 'us'
    if key not in _CACHE:
        _CACHE[key] = RegionOffsets(key)
    return _CACHE[key]
