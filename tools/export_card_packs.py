#!/usr/bin/env python3
"""Extract shop booster-pack art from original.gba into
src/png/packs/ (gitignored): one 64x88 PNG per pack plus a .bitcorr
mask (MSB of every palette byte, replayed by tools/pngtobin after a
PNG round-trip).  All outputs are ROM-derived; nothing is authored.

ROM layout (byte-checked against original.gba; bus addresses are
+0x08000000):
  0x0947EBB0  pointer table, 49 entries -> 64x88 8bpp bitmaps
              (stride 0x1600; table is immediately followed by the
              bitmap data it points at)
  0x094C2274  palettes, 49 entries x 96 bytes (48 colors, BGR555)

Slots 0..47 map in array order to src/data/shop.json packs and are
named after the slugified pack name; slot 48 is the generic pack-pile
graphic used by the shop UI and is named '_extra'.

The PNGs are the stored artifact; assembler-ready raw bins (.8bpp +
.gbapal) are derived at build time by tools/pngtobin into
tmp/gfx/<set>/ (gitignored).  Existing outputs are never overwritten unless
--force is passed.  With --verify, re-renders into a scratch directory
and compares byte-for-byte against src/png/packs/.
"""

import os
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom, shop as shop_db  # noqa: E402

NUM_PACK_SLOTS = shop_db.NUM_PACK_SLOTS
PTR_TABLE = 0x147EBB0      # file offsets (bus - 0x08000000)
PAL_BASE = 0x14C2274
PAL_SIZE = 96              # 48 colors x BGR555
BMP_SIZE = 0x1600          # 64x88, 8bpp tiled
WIDTH = 64
BPP = '8'

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def _pack_dir():
    return os.path.join(paths.PNG_DIR, 'packs')


def _names(packs: list) -> list:
    return shop_db.pack_art_stems(packs)


def _pointers() -> list:
    table = rom.read(PTR_TABLE, 4 * NUM_PACK_SLOTS)
    return list(struct.unpack(f'<{NUM_PACK_SLOTS}I', table))


def _render(index: int, name: str, out_dir: str, ptrs: list) -> None:
    pal = rom.read(PAL_BASE + index * PAL_SIZE, PAL_SIZE)
    bmp = rom.read(ptrs[index] - paths.ROM_BASE, BMP_SIZE)
    bin_path = os.path.join(out_dir, f'{name}.bin')
    pal_path = os.path.join(out_dir, f'{name}.gbapal')
    with open(bin_path, 'wb') as f:
        f.write(bmp)
    with open(pal_path, 'wb') as f:
        f.write(pal)
    # bintopng shells out to ./tools/gencorrection.py, so it must run
    # from the repo root; give it absolute paths.
    subprocess.run([BINTOPNG, bin_path, str(WIDTH), BPP], cwd=paths.ROOT,
                   check=True)
    os.unlink(bin_path)
    os.unlink(pal_path)


def _assets(name: str, out_dir: str) -> tuple[str, str]:
    return (os.path.join(out_dir, f'{name}.png'),
            os.path.join(out_dir, f'{name}.bitcorr'))


def extract(out_dir: str | None = None, force: bool = False) -> None:
    packs = shop_db.packs()
    out_dir = out_dir or _pack_dir()
    os.makedirs(out_dir, exist_ok=True)
    ptrs = _pointers()
    for index, name in enumerate(_names(packs)):
        png, corr = _assets(name, out_dir)
        if not force and os.path.exists(png):
            continue
        _render(index, name, out_dir, ptrs)


def verify() -> int:
    """Re-render every pack into a scratch dir and compare byte-for-byte."""
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_packs')
    if os.path.exists(scratch):
        for name in os.listdir(scratch):
            os.unlink(os.path.join(scratch, name))
    extract(scratch, force=True)

    bad = []
    for name in _names(shop_db.packs()):
        for path in _assets(name, _pack_dir()):
            base = os.path.basename(path)
            fresh = os.path.join(scratch, base)
            if os.path.exists(path) != os.path.exists(fresh):   # no .bitcorr when nothing to correct
                bad.append(f'{base}: missing' if os.path.exists(fresh) else f'{base}: unexpected')
            elif os.path.exists(path) and open(path, 'rb').read() != open(fresh, 'rb').read():
                bad.append(f'{base}: differs')
    if bad:
        print('\n'.join(bad))
        return 1
    print(f'verified: all {NUM_PACK_SLOTS} pack png/bitcorr pairs match ROM')
    return 0


def main() -> int:
    args = [a for a in sys.argv[1:] if a.startswith('--')]

    if '--verify' in args:
        return verify()

    extract(force='--force' in args)
    print(f'Extracted {NUM_PACK_SLOTS} pack png/bitcorr pairs '
          f'-> {_pack_dir()}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
