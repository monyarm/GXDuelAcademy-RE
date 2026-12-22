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

from gxda import paths, region_offsets, rom

BMP_ROOT = 0x11F24DC
PAL_ROOT = 0x1250780
REGION_END = 0x12515F4
BMP_SIZE = 4096
PAL_SIZE = 128


def _region():
    return rom.current_region()


def _offs():
    return region_offsets.offsets_for(_region())


def _u32_raw(off: int) -> int:
    return struct.unpack('<I', rom.read_region(_region(), off, 4))[0]


def bmp_root_offset() -> int:
    return _offs().map_offset(BMP_ROOT)


def pal_root_offset() -> int:
    return _offs().map_offset(PAL_ROOT)


def region_end_offset() -> int:
    return _offs().map_offset(REGION_END)


def num_portraits() -> int:
    """Root length: the first variant array starts right after it."""
    br = bmp_root_offset()
    n = (_u32_raw(br) - paths.ROM_BASE - br) // 4
    assert n == (struct.unpack('<I', rom.read_region(_region(), pal_root_offset(), 4))[0]
                 - paths.ROM_BASE - pal_root_offset()) // 4, 'root lengths differ'
    return n


def num_variants() -> int:
    """Array length: the first bitmap starts right after the first array."""
    first = _u32_raw(bmp_root_offset()) - paths.ROM_BASE
    return (_u32_raw(first) - paths.ROM_BASE - first) // 4


def tables() -> tuple[list, list]:
    """(variant_ptrs, pal_ptrs): per slot, variant file offsets; palettes."""
    region = _region()
    n, v = num_portraits(), num_variants()
    br_off, pr_off = bmp_root_offset(), pal_root_offset()
    br = struct.unpack(f'<{n}I', rom.read_region(region, br_off, 4 * n))
    pr = struct.unpack(f'<{n}I', rom.read_region(region, pr_off, 4 * n))
    variants = []
    for entry in br:
        off = entry - paths.ROM_BASE
        variants.append([p - paths.ROM_BASE
                         for p in struct.unpack(f'<{v}I', rom.read_region(region, off, 4 * v))])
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


def sheets() -> list:
    """One spritesheet per distinct variant array: (stem, palette offset,
    frame bitmap offsets, slots using it).  A frame is a distinct bitmap of
    the array, in first-use order; the stem is the first slot's."""
    from gxda import characters
    stems = characters.portrait_stems(characters.load())
    variants, pals = tables()
    out, by_array = [], {}
    for i, stem in enumerate(stems):
        key = tuple(variants[i])
        if key in by_array:
            out[by_array[key]][3].append(i)
            continue
        by_array[key] = len(out)
        out.append((stem, pals[i], list(dict.fromkeys(variants[i])), [i]))
    return out


def owner(chars: list, slots: list) -> int:
    """The slot whose characters.json entry holds the sheet's
    "portrait_variants": the first one that is not borrowing another
    character's portrait (the player slot borrows Jaden's)."""
    return next((i for i in slots if 'portrait' not in chars[i]), slots[0])


def variant_frames(variant_offsets: list, frames: list) -> list[int]:
    """Frame index of each expression variant."""
    return [frames.index(v) for v in variant_offsets]


def sheet_names() -> list:
    return [s[0] for s in sheets()]
