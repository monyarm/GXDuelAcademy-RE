#!/usr/bin/env python3
"""Extract monster-type icon graphics from original.gba into
src/png/icons/type/ (gitignored): one PNG per icon plus a .bitcorr mask
(MSB of every palette byte, replayed by tools/pngtobin after a PNG
round-trip).  All outputs are ROM-derived; nothing is authored.

ROM layout (pinned against the ROM layout and the former committed assets):
  0x10BCB38  icon tiles,   20 entries x 128 bytes (16x16 4bpp)
  0x10BD538  icon palettes, 20 entries x 32 bytes (16 colors)
Further icon sets of the same format (attribute icons) are listed in
src/data/icon_sets.jsonc and go to src/png/icons/<set>/<name>.png.
Both arrays use the same order as the ROM / types.json.

The PNGs are the stored artifact; assembler-ready raw bins (.4bpp +
.gbapal) are derived at build time by tools/pngtobin into
tmp/gfx/<set>/ (gitignored).  Existing outputs are never overwritten unless
--force is passed.  With --verify, re-renders into a scratch directory
and compares byte-for-byte against src/png/icons/.
"""

import os
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import jsonc, paths, pngio, rom, types  # noqa: E402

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


ICON_SETS_JSON = os.path.join(paths.DATA_DIR, 'icon_sets.jsonc')


def icon_sets() -> dict:
    """set -> [(name, tile offset, palette offset)] from icon_sets.jsonc;
    the icon count is derived from the tile/palette layout."""
    out = {}
    for name, d in jsonc.load_jsonc(ICON_SETS_JSON).items():
        names = d['names'] if 'names' in d else \
            [r['key'] for r in types._read(d['names_from']) if r['code']]   # coded rows, in order
        shared = 'palette' in d
        t, p = int(d['tiles'], 16), int(d['palette' if shared else 'palettes'], 16)
        n = (p - t) // TILE_SIZE
        assert n == len(names), f'{ICON_SETS_JSON}: {name} has {n} icons, {len(names)} names'
        out[name] = [(k, t + i * TILE_SIZE, p + (0 if shared else i * PAL_SIZE)) for i, k in enumerate(names)]
    return out


def all_icons() -> list:
    """(key, tile offset, palette offset); set icons keyed '<set>/<name>'."""
    out = [(f'type/{k}', TILE_BASE + i * TILE_SIZE, PAL_BASE + i * PAL_SIZE) for i, k in enumerate(ICON_KEYS)]
    for s, icons in icon_sets().items():
        out += [(f'{s}/{k}', t, p) for k, t, p in icons]
    return out


def _icon_dir():
    return os.path.join(paths.PNG_DIR, 'icons')


def _render(key: str, tile_off: int, pal_off: int, out_dir: str) -> None:
    """Render one icon's PNG + bitcorr into out_dir via tools/bintopng."""
    tiles = rom.read(tile_off, TILE_SIZE)
    pal = rom.read(pal_off, PAL_SIZE)
    os.makedirs(os.path.dirname(os.path.join(out_dir, key)), exist_ok=True)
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
    pngio.set_transparent(bin_path[:-4] + '.png', [0])   # GBA color 0


def _assets(key: str, out_dir: str) -> tuple[str, str]:
    return (os.path.join(out_dir, f'{key}.png'),
            os.path.join(out_dir, f'{key}.bitcorr'))


def extract(out_dir: str | None = None, force: bool = False) -> None:
    out_dir = out_dir or _icon_dir()
    os.makedirs(out_dir, exist_ok=True)
    for key, t, p in all_icons():
        png, corr = _assets(key, out_dir)
        if not force and os.path.exists(png):
            continue
        _render(key, t, p, out_dir)


def verify() -> int:
    """Re-render every icon into a scratch dir and compare byte-for-byte."""
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_icons')
    shutil.rmtree(scratch, ignore_errors=True)
    extract(scratch, force=True)

    bad = []
    for key, _, _ in all_icons():
        for path in _assets(key, _icon_dir()):
            name = os.path.relpath(path, _icon_dir())
            fresh = os.path.join(scratch, name)
            if os.path.exists(path) != os.path.exists(fresh):   # no .bitcorr when nothing to correct
                bad.append(f'{name}: ' + ('missing' if os.path.exists(fresh) else 'unexpected'))
            elif os.path.exists(path) and open(path, 'rb').read() != open(fresh, 'rb').read():
                bad.append(f'{name}: differs')
    if bad:
        print('\n'.join(bad))
        return 1
    print(f'verified: all {len(all_icons())} icon png/bitcorr pairs match ROM')
    return 0


def main() -> int:
    args = [a for a in sys.argv[1:] if a.startswith('--')]

    if '--verify' in args:
        return verify()

    extract(force='--force' in args)
    print(f'Extracted {len(all_icons())} icon png/bitcorr pairs '
          f'-> {_icon_dir()}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
