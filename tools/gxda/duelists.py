"""ROM layout of the duelist portrait art (see tools/export_duelists.py).

File offsets (bus - 0x08000000):
  0x11F24DC  bitmap root: one word per portrait slot -> arrays of
             variant pointers (64x64 8bpp, 4096 bytes each,
             deduplicated).  The root is immediately followed by the
             first array, and each array by its first bitmap, so both
             counts are derived (num_portraits / num_variants).
  0x1250780  palette root: one word per slot -> 128-byte palettes (64-color
             BGR555, deduplicated, contiguous)
  region ends at 0x12515F4
"""

import os
import struct

from gxda import paths, rom

BMP_ROOT = 0x11F24DC
PAL_ROOT = 0x1250780
REGION_END = 0x12515F4
BMP_SIZE = 4096
PAL_SIZE = 128


def _word(off: int) -> int:
    return struct.unpack('<I', rom.read(off, 4))[0] - paths.ROM_BASE


def num_portraits() -> int:
    """Root length: the first variant array starts right after it."""
    n = (_word(BMP_ROOT) - BMP_ROOT) // 4
    assert n == (_word(PAL_ROOT) - PAL_ROOT) // 4, 'root lengths differ'
    return n


def num_variants() -> int:
    """Array length: the first bitmap starts right after the first array."""
    first = _word(BMP_ROOT)
    return (_word(first) - first) // 4


def tables() -> tuple[list, list]:
    """(variant_ptrs, pal_ptrs): per slot, variant file offsets; palettes."""
    n, v = num_portraits(), num_variants()
    br = struct.unpack(f'<{n}I', rom.read(BMP_ROOT, 4 * n))
    pr = struct.unpack(f'<{n}I', rom.read(PAL_ROOT, 4 * n))
    variants = []
    for entry in br:
        off = entry - paths.ROM_BASE
        variants.append([p - paths.ROM_BASE
                         for p in struct.unpack(f'<{v}I', rom.read(off, 4 * v))])
    pals = [p - paths.ROM_BASE for p in pr]
    return variants, pals


def art_files() -> list:
    """(name, bitmap offset, palette offset) per distinct image.

    Slots share deduplicated blobs (slot 0 is Jaden's art again); each
    (bitmap, palette) pair is exported once, named after the first slot
    and variant that uses it, which is also the file the formatter
    incbins for the shared blob."""
    from gxda import characters
    stems = characters.portrait_stems(characters.load())
    variants, pals = tables()
    seen, out = set(), []
    for i, stem in enumerate(stems):
        for k, bmp in enumerate(variants[i]):
            if (bmp, pals[i]) not in seen:
                seen.add((bmp, pals[i]))
                out.append((f'{stem}_v{k}', bmp, pals[i]))
    return out


def art_names() -> list:
    return [name for name, _, _ in art_files()]
