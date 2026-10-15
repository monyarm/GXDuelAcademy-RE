#!/usr/bin/env python3
"""Extract duelist portrait art from original.gba into
src/png/duelists/ (gitignored): one spritesheet per character,
<stem>.png, its distinct 64x64 portraits side by side in that
character's palette (frame k at x = 64 k), plus a .bitcorr mask (MSB of
every palette byte, replayed by tools/pngtobin).  Which frame each of the
5 expression variants shows is "portrait_variants" in characters.json
(on the owning slot, see gxda.duelists.owner; added here when missing).

ROM layout (see tools/gxda/duelists.py; bus addresses are +0x08000000):
  0x091F24DC  bitmap root, one entry per slot -> variant pointer arrays
              (64x64 8bpp; blobs deduplicated across entries)
  0x09250780  palette root, one entry per slot -> 128 bytes each (deduplicated)

Slots are indexed by character id 0..28 from src/data/characters.json
(slot 0 is the player, sharing Jaden's art); files are named
<slug>_v<variant>.png.  Variants are expression frames (semantics not
yet mapped; v0 is the neutral portrait used in menus).

The PNGs are the stored artifact; assembler-ready raw bins (.8bpp +
.gbapal) are derived at build time by tools/pngtobin into
tmp/gfx/<set>/ (gitignored).  Existing outputs are never overwritten unless
--force is passed.  With --verify, re-renders into a scratch directory
and compares byte-for-byte against src/png/duelists/.
"""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import characters, duelists, paths, pngio, rom  # noqa: E402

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
    pngio.set_transparent(bin_path[:-4] + '.png', [0])   # GBA color 0


def _assets(name: str, out_dir: str) -> tuple[str, str]:
    return (os.path.join(out_dir, f'{name}.png'),
            os.path.join(out_dir, f'{name}.bitcorr'))


def extract(out_dir: str | None = None, force: bool = False) -> None:
    out_dir = out_dir or _dir()
    os.makedirs(out_dir, exist_ok=True)
    variants, _ = duelists.tables()
    chars = characters.load()
    changed = False
    for stem, pal, frames, slots in duelists.sheets():
        mapping = duelists.variant_frames(variants[slots[0]], frames)
        o = duelists.owner(chars, slots)
        if 'portrait_variants' not in chars[o]:
            chars[o]['portrait_variants'] = mapping
            changed = True
        png, corr = _assets(stem, out_dir)
        if not force and os.path.exists(png):
            continue
        tmp = []
        for k, bmp in enumerate(frames):
            _render(f'{stem}__f{k}', bmp, pal, out_dir)
            tmp.append(pngio.Image(os.path.join(out_dir, f'{stem}__f{k}.png')))
        w = WIDTH * len(frames)
        px = bytes(tmp[x // WIDTH].value(x % WIDTH, y)[0] for y in range(WIDTH) for x in range(w))
        pngio.write_indexed(png, w, WIDTH, px, tmp[0].palette, transparent=[0])
        first_corr = os.path.join(out_dir, f'{stem}__f0.bitcorr')
        if os.path.exists(first_corr):
            os.replace(first_corr, corr)
        for k in range(len(frames)):
            for ext in ('.png', '.bitcorr'):
                path = os.path.join(out_dir, f'{stem}__f{k}{ext}')
                if os.path.exists(path):
                    os.unlink(path)
    if changed and out_dir == _dir():
        characters.save(chars)


def verify() -> int:
    """Re-render every portrait into a scratch dir; compare byte-for-byte."""
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_duelists')
    if os.path.exists(scratch):
        for name in os.listdir(scratch):
            os.unlink(os.path.join(scratch, name))
    extract(scratch, force=True)

    bad = []
    names = duelists.sheet_names()
    for name in names:
        for path in _assets(name, _dir()):
            base = os.path.basename(path)
            fresh = os.path.join(scratch, base)
            if os.path.exists(path) != os.path.exists(fresh):   # no .bitcorr when nothing to correct
                bad.append(f'{base}: missing' if os.path.exists(fresh) else f'{base}: unexpected')
            elif os.path.exists(path) and open(path, 'rb').read() != open(fresh, 'rb').read():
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
    print(f'Extracted {len(duelists.sheets())} duelist sheets -> {_dir()}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
