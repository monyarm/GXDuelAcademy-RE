#!/usr/bin/env python3
"""Extract hi-res card artwork from original.gba into
src/png/cards/ (gitignored): one 80x80 PNG per card plus a .bitcorr
mask (MSB of every palette byte, replayed by tools/pngtobin after a
PNG round-trip).  All outputs are ROM-derived; nothing is authored.

ROM layout (verified against the yugiohgx-da research toolchain and
byte-checked; bus addresses are +0x08000000):
  0x087AA24C  palettes, 1201 entries x 128 bytes (64 colors, BGR555)
  0x087CFACC  bitmaps,  1201 entries x 6400 bytes
              (80x80 8bpp stored as a 10x10 grid of 8x8 tiles)
  0x08F61184  thumbnail palettes, 1201 x 64 bytes (32 colors)
  0x08F73DC4  thumbnail bitmaps,  1201 x 1024 bytes (32x32 8bpp tiles;
              loaded by LoadCardDisplayToVram) -> src/png/card_thumbs/

Entry 0 is a dummy slot; real cards are indices 1..1200 and map to
src/data/card.json in array order.  Files are named after the zero-
padded card password (card.json passcode); the dummy slot is '_dummy'.

The PNGs are the stored artifact; assembler-ready raw bins (.8bpp +
.gbapal) are derived at build time by tools/pngtobin into
tmp/gfx/<set>/ (gitignored).  Existing outputs are never overwritten unless
--force is passed.  With --verify, re-renders into a scratch directory
and compares byte-for-byte against src/png/cards/.
"""

import json
import os
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import cards as cards_db, paths, rom  # noqa: E402

NUM_CARDS = 1200           # real cards; entry 0 of each array is dummy
# subdir: (palette base, bitmap base, palette size, bitmap size, width);
# file offsets (bus - 0x08000000)
SETS = {
    'cards': (0x7AA24C, 0x7CFACC, 128, 6400, 80),
    'card_thumbs': (0xF61184, 0xF73DC4, 64, 1024, 32),
}
BPP = '8'

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def _card_dir(subdir: str = 'cards'):
    return os.path.join(paths.PNG_DIR, subdir)


def _names(cards: list) -> list:
    return cards_db.art_file_stems(cards)


def _render(index: int, name: str, out_dir: str, subdir: str) -> None:
    pal_base, bmp_base, pal_size, bmp_size, width = SETS[subdir]
    pal = rom.read(pal_base + index * pal_size, pal_size)
    bmp = rom.read(bmp_base + index * bmp_size, bmp_size)
    bin_path = os.path.join(out_dir, f'{name}.bin')
    pal_path = os.path.join(out_dir, f'{name}.gbapal')
    with open(bin_path, 'wb') as f:
        f.write(bmp)
    with open(pal_path, 'wb') as f:
        f.write(pal)
    # bintopng shells out to ./tools/gencorrection.py, so it must run
    # from the repo root; give it absolute paths.
    subprocess.run([BINTOPNG, bin_path, str(width), BPP], cwd=paths.ROOT,
                   check=True)
    os.unlink(bin_path)
    os.unlink(pal_path)


def _assets(name: str, out_dir: str) -> tuple[str, str]:
    return (os.path.join(out_dir, f'{name}.png'),
            os.path.join(out_dir, f'{name}.bitcorr'))


def extract(out_root: str | None = None, force: bool = False) -> None:
    with open(paths.CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    for subdir in SETS:
        out_dir = os.path.join(out_root, subdir) if out_root else _card_dir(subdir)
        os.makedirs(out_dir, exist_ok=True)
        for index, name in enumerate(_names(cards)):
            png, corr = _assets(name, out_dir)
            if not force and os.path.exists(png):
                continue
            _render(index, name, out_dir, subdir)


def verify() -> int:
    """Re-render every artwork into a scratch dir and compare byte-for-byte."""
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_cards')
    shutil.rmtree(scratch, ignore_errors=True)
    extract(scratch, force=True)

    bad = []
    with open(paths.CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    for subdir in SETS:
        for name in _names(cards):
            for path in _assets(name, _card_dir(subdir)):
                base = os.path.basename(path)
                fresh = os.path.join(scratch, subdir, base)
                if os.path.exists(path) != os.path.exists(fresh):   # no .bitcorr when nothing to correct
                    bad.append(f'{subdir}/{base}: ' + ('missing' if os.path.exists(fresh) else 'unexpected'))
                elif os.path.exists(path) and open(path, 'rb').read() != open(fresh, 'rb').read():
                    bad.append(f'{subdir}/{base}: differs')
    if bad:
        print('\n'.join(bad))
        return 1
    print(f'verified: all {len(SETS) * (NUM_CARDS + 1)} card png/bitcorr pairs match ROM')
    return 0


def main() -> int:
    args = [a for a in sys.argv[1:] if a.startswith('--')]

    if '--verify' in args:
        return verify()

    extract(force='--force' in args)
    print(f'Extracted {NUM_CARDS + 1} card png/bitcorr pairs '
          f'-> {_card_dir()}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
