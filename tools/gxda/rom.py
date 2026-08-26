"""original.gba access for exporter tools."""

import os

from gxda import paths


def open_rom():
    assert os.path.exists(paths.ROM_PATH), (
        f'{paths.ROM_PATH} not found; exporters require the original ROM')
    return open(paths.ROM_PATH, 'rb')


def read(offset: int, size: int) -> bytes:
    """Slice `size` bytes at a file offset (not bus address)."""
    with open_rom() as f:
        f.seek(offset)
        data = f.read(size)
    assert len(data) == size, (hex(offset), size, len(data))
    return data
