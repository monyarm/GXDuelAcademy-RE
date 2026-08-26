#!/usr/bin/env python3
"""Extract monster-type icon graphics from original.gba into
src/png/icons/ (gitignored): one PNG per icon plus a .bitcorr mask
(MSB of every palette byte, replayed by tools/pngtobin after a PNG
round-trip).  All outputs are ROM-derived; nothing is authored.

ROM layout (pinned against main.S and the former committed assets):
  0x10BCB38  icon tiles,   20 entries x 128 bytes (16x16 4bpp)
  0x10BD538  icon palettes, 20 entries x 32 bytes (16 colors)
Both arrays use the same order as main.S / types.json.

The PNGs are the stored artifact; assembler-ready raw bins (.4bpp +
.gbapal) are derived at build time by tools/pngtobin and land next to
the PNGs (gitignored).  Existing outputs are never overwritten unless
--force is passed.  With --verify, re-renders into a scratch directory
and compares byte-for-byte against src/png/icons/.
"""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom, types  # noqa: E402

# Icon keys and order come from the type registry (races array) — the
# same registry that names the icons in generated assembly and defines
# the packed-word race codes.
ICON_KEYS = types.race_keys()

# File offsets (bus addresses are +0x08000000).
TILE_BASE = 0x10BCB38
PAL_BASE = 0x10BD538
TILE_SIZE = 128           # 16x16, 4bpp
PAL_SIZE = 32             # 16 colors x BGR555
WIDTH = 16                # pixel width of one icon
BPP = '4'

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def _icon_dir():
    return os.path.join(paths.PNG_DIR, 'icons')


def _render(key: str, out_dir: str) -> None:
    """Render one icon's PNG + bitcorr into out_dir via tools/bintopng."""
    tiles = rom.read(TILE_BASE + ICON_KEYS.index(key) * TILE_SIZE, TILE_SIZE)
    pal = rom.read(PAL_BASE + ICON_KEYS.index(key) * PAL_SIZE, PAL_SIZE)
    bin_path = os.path.join(out_dir, f'{key}.bin')
    pal_path = os.path.join(out_dir, f'{key}.gbapal')
    with open(bin_path, 'wb') as f:
        f.write(tiles)
    with open(pal_path, 'wb') as f:
        f.write(pal)
    # bintopng shells out to ./tools/gencorrection.py, so it must run
    # from the repo root; give it absolute paths.
    subprocess.run([BINTOPNG, bin_path, str(WIDTH), BPP], cwd=paths.ROOT,
                   check=True)
    os.unlink(bin_path)
    os.unlink(pal_path)


def _assets(key: str, out_dir: str) -> tuple[str, str]:
    return (os.path.join(out_dir, f'{key}.png'),
            os.path.join(out_dir, f'{key}.bitcorr'))


def extract(out_dir: str | None = None, force: bool = False) -> None:
    out_dir = out_dir or _icon_dir()
    os.makedirs(out_dir, exist_ok=True)
    for key in ICON_KEYS:
        png, corr = _assets(key, out_dir)
        if not force and os.path.exists(png) and os.path.exists(corr):
            continue
        _render(key, out_dir)


def verify() -> int:
    """Re-render every icon into a scratch dir and compare byte-for-byte."""
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_icons')
    if os.path.exists(scratch):
        for name in os.listdir(scratch):
            os.unlink(os.path.join(scratch, name))
    extract(scratch, force=True)

    bad = []
    for key in ICON_KEYS:
        for path in _assets(key, _icon_dir()):
            name = os.path.basename(path)
            fresh = os.path.join(scratch, name)
            if not os.path.exists(path):
                bad.append(f'{name}: missing')
            elif open(path, 'rb').read() != open(fresh, 'rb').read():
                bad.append(f'{name}: differs')
    if bad:
        print('\n'.join(bad))
        return 1
    print(f'verified: all {len(ICON_KEYS)} icon png/bitcorr pairs match ROM')
    return 0


def main() -> int:
    args = [a for a in sys.argv[1:] if a.startswith('--')]

    if '--verify' in args:
        return verify()

    extract(force='--force' in args)
    print(f'Extracted {len(ICON_KEYS)} icon png/bitcorr pairs '
          f'-> {_icon_dir()}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
