"""Multi-palette 4bpp tile sheets listed in src/data/ui_gfx.jsonc."""

import os

from gxda import jsonc, paths

REGISTRY = os.path.join(paths.DATA_DIR, 'ui_gfx.jsonc')


def load() -> dict:
    """asset -> dict(tiles, size, width, palettes, names) (offsets as ints)."""
    out = {}
    for name, d in jsonc.load_jsonc(REGISTRY).items():
        t, p = int(d['tiles'], 16), int(d['palettes'], 16)
        size = int(d['size'], 16) if 'size' in d else p - t
        assert size % (32 * d['width']) == 0, f'{name}: {size // 32} tiles do not fill rows of {d["width"]}'
        out[name] = dict(tiles=t, size=size, width=d['width'], palettes=p, names=d['names'])
    return out


def art_names() -> list:
    """<asset>/<palette> for every exported PNG."""
    return [f'{a}/{n}' for a, d in load().items() for n in d['names']]
