"""ROM access for exporter tools.

Offsets in extractors and registries are canonical US file offsets.  When a
build/extraction targets another region, `read()` maps the canonical offset
through that region's committed layout manifest (gxda.region_offsets) and
reads the target ROM; explicit `read_region()` reads a region file offset as-is.
"""

import os
import sys

from gxda import paths

_REGIONS = ('us', 'eu', 'jp')


def rom_path(region: str = 'us') -> str:
    name = {'us': 'us.gba', 'eu': 'eu.gba', 'jp': 'jp.gba'}[region]
    return os.path.join(paths.ROMS_DIR, name)


def open_rom(region: str = None):
    path = rom_path(region or current_region())
    assert os.path.exists(path), f'{path} not found; exporters require the region ROM'
    return open(path, 'rb')


def available_regions() -> list[str]:
    return [r for r in _REGIONS if os.path.exists(rom_path(r))]


def base_region() -> str:
    """The region extraction/build operates on: GXDA_REGION, else the first
    available ROM (US, EU, JP)."""
    env = os.environ.get('GXDA_REGION')
    if env in _REGIONS:
        return env
    avail = available_regions()
    return avail[0] if avail else 'us'


def current_region() -> str:
    """Region used by extractors: GXDA_REGION, else --region on the command
    line, else the base region."""
    env = os.environ.get('GXDA_REGION')
    if env in _REGIONS:
        return env
    argv = sys.argv[1:]
    if '--region' in argv:
        i = argv.index('--region')
        if i + 1 < len(argv) and argv[i + 1] in _REGIONS:
            return argv[i + 1]
    return base_region()


def read_region(region: str, offset: int, size: int) -> bytes:
    """Slice `size` bytes of a region ROM at a file offset (not bus address)."""
    with open_rom(region) as f:
        f.seek(offset)
        data = f.read(size)
    assert len(data) == size, (region, hex(offset), size, len(data))
    return data


def read_in(region: str, offset: int, size: int) -> bytes:
    """Read canonical US file offset `offset` from `region`."""
    from gxda import region_offsets
    mapped = region_offsets.offsets_for(region).map_offset(offset)
    return read_region(region, mapped, size)


def read(offset: int, size: int) -> bytes:
    """Slice canonical US offset bytes from the current extraction region."""
    return read_in(current_region(), offset, size)


def read_raw(offset: int, size: int, region: str = None) -> bytes:
    """Read a region file offset directly (for pointers read from a region ROM)."""
    return read_region(region or current_region(), offset, size)
