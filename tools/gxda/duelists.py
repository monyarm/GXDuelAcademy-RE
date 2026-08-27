"""ROM layout of the duelist portrait art (see tools/export_duelists.py).

File offsets (bus - 0x08000000):
  0x11F24DC  bitmap root: 29 words -> 20-byte arrays of 5 variant
             pointers (64x64 8bpp, 4096 bytes each, deduplicated)
  0x1250780  palette root: 29 words -> 128-byte palettes (64-color
             BGR555, deduplicated, contiguous)
  region ends at 0x12515F4
"""

import os
import struct

from gxda import paths, rom

NUM_PORTRAITS = 29
NUM_VARIANTS = 5
BMP_ROOT = 0x11F24DC
PAL_ROOT = 0x1250780
REGION_END = 0x12515F4
BMP_SIZE = 4096
PAL_SIZE = 128


def tables() -> tuple[list, list]:
    """(variant_ptrs, pal_ptrs): 29 lists of 5 file offsets; 29 palettes."""
    br = struct.unpack('<29I', rom.read(BMP_ROOT, 4 * NUM_PORTRAITS))
    pr = struct.unpack('<29I', rom.read(PAL_ROOT, 4 * NUM_PORTRAITS))
    variants = []
    for entry in br:
        off = entry - paths.ROM_BASE
        variants.append([p - paths.ROM_BASE
                         for p in struct.unpack('<5I', rom.read(off, 20))])
    pals = [p - paths.ROM_BASE for p in pr]
    return variants, pals


def art_names() -> list:
    """<stem>_v<k> for all 145 art assets."""
    from gxda import characters
    stems = characters.portrait_stems(characters.load())
    return [f'{stem}_v{k}' for stem in stems for k in range(NUM_VARIANTS)]
