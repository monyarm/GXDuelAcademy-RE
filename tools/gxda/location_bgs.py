"""Location backgrounds: the full-screen BG shown in each map location,
per time of day (location ids/periods as in gxda.locations).

ROM (file offsets):
  0x12A45D0  three 26-word root tables (tiles, palettes, maps), entry i
             pointing at location i's record +0 / +12 / +24
  records    36 bytes: tiles[3 periods], palettes[3], maps[3]; locations
             with identical content share a record
  blobs      each 16-byte aligned (zero padding): tiles {u32 size, 4bpp
             tiles drawn from VRAM tile 1}, map {u32 0x800, 32x32 u16
             entries}, palette up to 128 BGR555 colors (8 banks), no
             header: as many as fit before the next blob (the loader
             always copies 128, reading into the next blob when shorter)
  ends at    0x13E9130
_F_0809C854(location, period) loads them.  Record and blob order are not
derivable and are kept in the exported layout.json."""

import os
import struct

from gxda import locations, paths, region_offsets, rom

ROOT = 0x12A45D0
END = 0x13E9130
KINDS = ('tiles', 'palette', 'map')
PAL_BYTES = 256
DIR = os.path.join(paths.PNG_DIR, 'location_backgrounds')
LAYOUT = os.path.join(DIR, 'layout.json')


def _region():
    region = rom.current_region()
    return region, region_offsets.offsets_for(region)


def _w(off: int, raw: bool = False) -> int:
    region, _ = _region()
    if raw:
        return struct.unpack('<I', rom.read_region(region, off, 4))[0]
    return struct.unpack('<I', rom.read(off, 4))[0]


def records() -> list[int]:
    """Record file offset per location id."""
    region, offs = _region()
    root = offs.map_offset(ROOT)
    return [_w(root + 4 * i, raw=True) - paths.ROM_BASE for i in range(locations.NUM_LOCATIONS)]


def blobs(record: int) -> dict:
    """kind -> [blob offset per period]."""
    return {k: [_w(record + 4 * (3 * j + p), raw=True) - paths.ROM_BASE for p in range(3)]
            for j, k in enumerate(KINDS)}


def all_blobs() -> list[int]:
    return sorted({o for r in records() for v in blobs(r).values() for o in v})


def blob_size(kind: str, off: int) -> int:
    region, offs = _region()
    if kind == 'palette':
        offs_list = all_blobs() + [offs.map_offset(END)]
        return min(PAL_BYTES, offs_list[offs_list.index(off) + 1] - off)
    return 4 + _w(off, raw=True)
