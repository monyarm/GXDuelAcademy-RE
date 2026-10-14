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
  0x094C34D4  small pack images (pack piles): pointer table, 49 entries
              -> 48x72 8bpp bitmaps (0xD80 bytes), followed by them
  0x094ECB18  small-image palettes, 49 x 96 bytes
  -> src/png/packs/small/<name>.png
Images drop blank (color 0) space on the right and bottom; the build pads
it back (tools/pngpad.py).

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
import shutil
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, pngio, rom, shop as shop_db  # noqa: E402

NUM_PACK_SLOTS = shop_db.NUM_PACK_SLOTS
PAL_SIZE = 96              # 48 colors x BGR555
# subdir of src/png/packs: (pointer table, palettes, bitmap size, width);
# file offsets (bus - 0x08000000)
SETS = {
    '': (0x147EBB0, 0x14C2274, 0x1600, 64),        # 64x88
    'small': (0x14C34D4, 0x14ECB18, 0xD80, 48),     # 48x72
}
BPP = '8'

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def _pack_dir():
    return os.path.join(paths.PNG_DIR, 'packs')


def _names(packs: list) -> list:
    return shop_db.pack_art_stems(packs)


def _pointers(table: int) -> list:
    return list(struct.unpack(f'<{NUM_PACK_SLOTS}I', rom.read(table, 4 * NUM_PACK_SLOTS)))


def _render(index: int, name: str, out_dir: str, subdir: str) -> None:
    table, pal_base, bmp_size, width = SETS[subdir]
    pal = rom.read(pal_base + index * PAL_SIZE, PAL_SIZE)
    bmp = rom.read(_pointers(table)[index] - paths.ROM_BASE, bmp_size)
    bin_path = os.path.join(out_dir, f'{name}.bin')
    pal_path = os.path.join(out_dir, f'{name}.gbapal')
    with open(bin_path, 'wb') as f:
        f.write(bmp)
    with open(pal_path, 'wb') as f:
        f.write(pal)
    # bintopng shells out to ./tools/gencorrection.py, so it must run
    # from the repo root; give it absolute paths.
    subprocess.run([BINTOPNG, bin_path, str(width), BPP], cwd=paths.ROOT,
                   check=True, stdout=subprocess.DEVNULL)
    os.unlink(bin_path)
    os.unlink(pal_path)
    pngio.set_transparent(bin_path[:-4] + '.png', [0])   # GBA color 0
    png = bin_path[:-4] + '.png'
    pngio.resize_indexed(png, png, *pngio.trim_box(png))   # drop blank right/bottom space


def _assets(name: str, out_dir: str) -> tuple[str, str]:
    return (os.path.join(out_dir, f'{name}.png'),
            os.path.join(out_dir, f'{name}.bitcorr'))


def extract(out_root: str | None = None, force: bool = False) -> None:
    packs = shop_db.packs()
    for subdir in SETS:
        out_dir = os.path.join(out_root or _pack_dir(), subdir)
        os.makedirs(out_dir, exist_ok=True)
        for index, name in enumerate(_names(packs)):
            png, corr = _assets(name, out_dir)
            if not force and os.path.exists(png):
                continue
            _render(index, name, out_dir, subdir)


def verify() -> int:
    """Re-render every pack into a scratch dir and compare byte-for-byte."""
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_packs')
    shutil.rmtree(scratch, ignore_errors=True)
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
