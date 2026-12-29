"""locations.jsonc access + ROM layout of the map location thumbnails.

Layout (see docs/RE/research/location_thumbnails.md; file offsets):
  0x1772E14  root table, 6 words -> 6 x NUM_LOCATIONS-entry pointer tables
             (bitmaps morning/afternoon/night, then palettes)
  bitmap ptr -> 4-byte size header (0x1800) + 6144 bytes 96x64 8bpp
  palette ptr -> 128 bytes, 64-color BGR555
  blob region ends at 0x17D54A0
"""

import os
import struct

from gxda import jsonc, paths, region_offsets, rom

LOCATIONS_JSON = os.path.join(paths.DATA_DIR, 'locations.jsonc')
NUM_LOCATIONS = len(jsonc.load_jsonc(LOCATIONS_JSON)['locations'])
PERIODS = ('morning', 'afternoon', 'night')
PERIOD_LABELS = {
    'morning': 'Morning',
    'afternoon': 'Afternoon',
    'night': 'Night',
}
ROOT = 0x1772E14
BLOB_END = 0x17D54A0
BMP_SIZE = 6144
BMP_HEADER = 4
PAL_SIZE = 128


def load_data() -> dict:
    """Load and validate the authored location hierarchy."""
    data = jsonc.load_jsonc(LOCATIONS_JSON)
    assert isinstance(data, dict), 'locations.jsonc must contain an object'
    locs = data.get('locations')
    assert isinstance(locs, list) and locs, 'locations must be a non-empty list'
    extras = data.get('extras', {})
    assert isinstance(extras, dict), 'extras must be an object'
    for i, loc in enumerate(locs):
        assert isinstance(loc, dict), f'locations[{i}] must be an object'
        assert loc.get('id') == i, f'locations[{i}].id must be {i}'
        for key in ('area', 'name'):
            assert isinstance(loc.get(key), str) and loc[key], f'locations[{i}].{key}'
    return data


def load() -> list:
    """Return flattened locations with all build-time values derived."""
    data = load_data()
    rows = []
    for loc in data['locations']:
        display = f"{loc['area']} ({loc['name']})"
        rows.append({
            'code': loc['id'],
            'area': loc['area'],
            'name': loc['name'],
            'display_name': display,
            'asset_name': {
                period: f'{display} [{PERIOD_LABELS[period]}]'
                for period in PERIODS
            },
        })
    return rows


def area_titles(data: dict | None = None) -> list:
    """Area names in first-appearance order."""
    out = []
    for loc in (data or load_data())['locations']:
        if loc['area'] not in out:
            out.append(loc['area'])
    return out


def short_titles(data: dict | None = None) -> list:
    """Derive the ROM's reverse-order, de-duplicated dorm short names."""
    areas = area_titles(data)
    out = []
    for area in reversed(areas):
        short = _short_title(area)
        if short is None:
            continue
        if short not in out:
            out.append(short)
    return out


def physical_short_titles(data: dict | None = None) -> list:
    """Return unique dorm short names in their physical string order."""
    out = []
    for area in area_titles(data):
        short = _short_title(area)
        if short is not None and short not in out:
            out.append(short)
    return out


def _short_title(area: str) -> str | None:
    if not area.endswith(' Dorm'):
        return None
    return area.split(' - ', 1)[0].removesuffix(' Dorm')


def root_offset(region=None) -> int:
    region = region or rom.current_region()
    return region_offsets.offsets_for(region).map_offset(ROOT)


def blob_end_offset(region=None) -> int:
    region = region or rom.current_region()
    return region_offsets.offsets_for(region).map_offset(BLOB_END)


def tables() -> tuple[list, list]:
    """(bmp_ptrs, pal_ptrs): per period, NUM_LOCATIONS file-offset blob addresses."""
    region = rom.current_region()
    root = struct.unpack('<6I', rom.read_region(region, root_offset(region), 24))
    out = []
    for half in (root[0:3], root[3:6]):
        per = []
        for table_addr in half:
            ptrs = struct.unpack(f'<{NUM_LOCATIONS}I', rom.read_region(region, table_addr - paths.ROM_BASE,
                                                         4 * NUM_LOCATIONS))
            per.append([p - paths.ROM_BASE for p in ptrs])
        out.append(per)
    return out[0], out[1]


def art_names() -> list:
    """Full human-readable thumbnail stems, location order then period."""
    return [row['asset_name'][period] for row in load() for period in PERIODS]
