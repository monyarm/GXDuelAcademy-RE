#!/usr/bin/env python3
"""Extract monster-type icon graphics from original.gba into
src/png/icons/ (gitignored): raw 4bpp tiles, GBAPAL palettes, and the
.bitcorr mask (MSB of every palette byte, replayed by pngtobin after a
PNG round-trip).  All outputs are ROM-derived; nothing is authored.

ROM layout (pinned against main.S and the former committed assets):
  0x10BCB38  icon tiles,   20 entries x 128 bytes (16x16 4bpp)
  0x10BD538  icon palettes, 20 entries x 32 bytes (16 colors)
Both arrays use the same order as main.S / types.json.

Pass --png to also render viewable PNGs via the compiled tools/bintopng
binary (dev convenience only; not needed by the build).
With --verify, compares outputs against reference files.
"""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom  # noqa: E402

ICON_KEYS = [
    'dragon', 'zombie', 'fiend', 'pyro', 'sea-serpent',
    'rock', 'machine', 'fish', 'dinosaur', 'insect',
    'beast', 'beast-warrior', 'plant', 'aqua', 'warrior',
    'winged-beast', 'fairy', 'spellcaster', 'thunder', 'reptile',
]

# File offsets (bus addresses are +0x08000000).
TILE_BASE = 0x10BCB38
PAL_BASE = 0x10BD538
TILE_SIZE = 128           # 16x16, 4bpp
PAL_SIZE = 32             # 16 colors x BGR555


def _icon_dir():
    return os.path.join(paths.PNG_DIR, 'icons')


def extract_bitcorr(pal_bytes: bytes) -> bytes:
    """MSB of every palette byte packed into a bitmask.

    Same derivation as tools/gencorrection.py (which bintopng shells out
    to); inlined here so extraction has no shell dependency.
    """
    bit_string = ''.join(str((b >> 7) & 1) for b in pal_bytes)
    bit_string += '0' * (-len(bit_string) % 8)
    return bytes(int(bit_string[i:i + 8], 2)
                 for i in range(0, len(bit_string), 8))


def extract(out_dir: str | None = None) -> None:
    out_dir = out_dir or _icon_dir()
    os.makedirs(out_dir, exist_ok=True)
    for i, key in enumerate(ICON_KEYS):
        tiles = rom.read(TILE_BASE + i * TILE_SIZE, TILE_SIZE)
        pal = rom.read(PAL_BASE + i * PAL_SIZE, PAL_SIZE)
        with open(os.path.join(out_dir, f'{key}.4bpp'), 'wb') as f:
            f.write(tiles)
        with open(os.path.join(out_dir, f'{key}.gbapal'), 'wb') as f:
            f.write(pal)
        with open(os.path.join(out_dir, f'{key}.bitcorr'), 'wb') as f:
            f.write(extract_bitcorr(pal))


def main() -> int:
    args = [a for a in sys.argv[1:] if a.startswith('--')]
    out_dir = _icon_dir()

    if '--verify' in args:
        bad = []
        for i, key in enumerate(ICON_KEYS):
            want_tiles = rom.read(TILE_BASE + i * TILE_SIZE, TILE_SIZE)
            want_pal = rom.read(PAL_BASE + i * PAL_SIZE, PAL_SIZE)
            checks = (
                (f'{key}.4bpp', want_tiles),
                (f'{key}.gbapal', want_pal),
                (f'{key}.bitcorr', extract_bitcorr(want_pal)),
            )
            for name, want in checks:
                path = os.path.join(out_dir, name)
                if not os.path.exists(path):
                    bad.append(f'{name}: missing')
                elif open(path, 'rb').read() != want:
                    bad.append(f'{name}: differs')
        if bad:
            print('\n'.join(bad))
            return 1
        print(f'verified: all {len(ICON_KEYS)} icon asset triples match ROM')
        return 0

    extract()

    if '--png' in args:
        bintopng = os.path.join(paths.ROOT, 'tools', 'bintopng')
        for key in ICON_KEYS:
            bin_path = os.path.join(out_dir, f'{key}.bin')
            # bintopng expects <name>.bin alongside .gbapal; provide the
            # alias without disturbing the canonical .4bpp name used by
            # main.S incbins.
            os.link(os.path.join(out_dir, f'{key}.4bpp'), bin_path)
            os.system(f'{bintopng} {bin_path} 16')
            os.unlink(bin_path)

    print(f'Extracted {len(ICON_KEYS)} icon tile/palette/mask triples '
          f'-> {out_dir}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
