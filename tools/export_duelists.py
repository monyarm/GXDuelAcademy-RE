#!/usr/bin/env python3
"""Extract duelist portrait art from original.gba into
src/png/duelists/ (gitignored): one 64x64 PNG per character id and
expression variant plus a .bitcorr mask (MSB of every palette byte,
replayed by tools/pngtobin after a PNG round-trip).  All outputs are
ROM-derived; nothing is authored.

ROM layout (see tools/gxda/duelists.py; bus addresses are +0x08000000):
  0x091F24DC  bitmap root, 29 entries -> 5 variant pointers each
              (64x64 8bpp; blobs deduplicated across entries)
  0x09250780  palette root, 29 entries -> 128 bytes each (deduplicated)

Slots are indexed by character id 0..28 from src/data/characters.json
(slot 0 is the player, sharing Jaden's art); files are named
<slug>_v<variant>.png.  Variants are expression frames (semantics not
yet mapped; v0 is the neutral portrait used in menus).

The PNGs are the stored artifact; assembler-ready raw bins (.8bpp +
.gbapal) are derived at build time by tools/pngtobin and land next to
the PNGs (gitignored).  Existing outputs are never overwritten unless
--force is passed.  With --verify, re-renders into a scratch directory
and compares byte-for-byte against src/png/duelists/.
"""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import characters, duelists, paths, rom  # noqa: E402

WIDTH = 64
BPP = '8'
BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def _dir():
    return os.path.join(paths.PNG_DIR, 'duelists')


def _render(name: str, bmp_off: int, pal_off: int, out_dir: str) -> None:
    pal = rom.read(pal_off, duelists.PAL_SIZE)
    bmp = rom.read(bmp_off, duelists.BMP_SIZE)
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
    variants, pals = duelists.tables()
    stems = characters.portrait_stems(characters.load())
    out_dir = out_dir or _dir()
    os.makedirs(out_dir, exist_ok=True)
    for i, stem in enumerate(stems):
        for k in range(duelists.NUM_VARIANTS):
            name = f'{stem}_v{k}'
            png, corr = _assets(name, out_dir)
            if not force and os.path.exists(png) and os.path.exists(corr):
                continue
            _render(name, variants[i][k], pals[i], out_dir)


def verify() -> int:
    """Re-render every portrait into a scratch dir; compare byte-for-byte."""
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_duelists')
    if os.path.exists(scratch):
        for name in os.listdir(scratch):
            os.unlink(os.path.join(scratch, name))
    extract(scratch, force=True)

    bad = []
    names = duelists.art_names()
    for name in names:
        for path in _assets(name, _dir()):
            base = os.path.basename(path)
            fresh = os.path.join(scratch, base)
            if not os.path.exists(path):
                bad.append(f'{base}: missing')
            elif open(path, 'rb').read() != open(fresh, 'rb').read():
                bad.append(f'{base}: differs')
    if bad:
        print('\n'.join(bad))
        return 1
    print(f'verified: all {len(names)} duelist png/bitcorr pairs match ROM')
    return 0


def main() -> int:
    args = [a for a in sys.argv[1:] if a.startswith('--')]

    if '--verify' in args:
        return verify()

    extract(force='--force' in args)
    n = duelists.NUM_PORTRAITS * duelists.NUM_VARIANTS
    print(f'Extracted {n} duelist png/bitcorr pairs -> {_dir()}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
