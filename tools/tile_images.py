#!/usr/bin/env python3
"""Plain tile pictures listed in src/data/tile_images.jsonc: tiles in
row-major order at a fixed width, no map.

  python3 tools/tile_images.py export [--force] -> src/png/<key>.png (+ .bitcorr)
  python3 tools/tile_images.py format           -> tmp/generated/<key>.S
The generated file holds the image's own palette (if any) followed by its
tiles; labels <key with / as _> and <...>_pal.  "sized": the tiles carry a
u32 byte count before them (the label marks it) and are padded to 16
bytes after ("tiles" is still the offset of the first tile).  A palette
not next to the tiles is written to <key>_palette.S, included at its own
place."""

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, bitcorr, jsonc, ldruns, paths, pngio, rom  # noqa: E402
from gxda.scenes import bgr, rgb  # noqa: E402

REGISTRY = os.path.join(paths.DATA_DIR, 'tile_images.jsonc')


def images() -> dict:
    out = {}
    for key, e in jsonc.load_jsonc(REGISTRY).items():
        e = dict(e, tiles=int(e['tiles'], 16))
        for k in ('palette', 'view_palette'):
            if k in e:
                e[k] = int(e[k], 16)
        if 'palette' in e:
            tile_end = e['tiles'] + 8 * e['bpp'] * e['count'] + (4 if e.get('sized') else 0)
            e['palette_apart'] = not (e['palette'] + 2 * e['colors'] == e['tiles'] or e['palette'] == tile_end)
        out[key] = e
    return out


def ld_objects() -> list:
    """[(file offset, object, part, run spec)] for gxda.ldruns: "tiles" (<key>, with a palette
    stored next to it) and "palette" (<key>_palette, a palette stored apart)."""
    out = []
    for key, e in images().items():
        start = e['tiles']
        if 'palette' in e and not e['palette_apart']:
            start = min(start, e['palette'])
        out.append((start, key, 'tiles', e.get('run')))
        if 'palette' in e and e['palette_apart']:
            out.append((e['palette'], f'{key}_palette', 'palette', e.get('run')))
    return out


def _png(key: str) -> str:
    return os.path.join(paths.PNG_DIR, key + '.png')


def export(force: bool) -> None:
    for key, e in images().items():
        if not force and os.path.exists(_png(key)):
            continue
        ts = 8 * e['bpp']
        data = rom.read(e['tiles'], ts * e['count'])
        pal = struct.unpack(f"<{e['colors']}H", rom.read(e.get('palette', e.get('view_palette')), 2 * e['colors']))
        w = e['width']
        width, height = 8 * w, 8 * -(-e['count'] // w)
        px = bytearray(width * height)
        for t in range(e['count']):
            tile = data[t * ts:(t + 1) * ts]
            for i in range(64):
                v = tile[i] if e['bpp'] == 8 else tile[i // 2] >> 4 * (i & 1) & 15
                px[((t // w) * 8 + i // 8) * width + (t % w) * 8 + i % 8] = v
        os.makedirs(os.path.dirname(_png(key)), exist_ok=True)
        pngio.write_indexed(_png(key), width, height, bytes(px), [rgb(c) for c in pal],
                            transparent=[0] if e.get('transparent') else ())
        if 'palette' in e:
            bitcorr.write(_png(key)[:-4] + '.bitcorr', list(pal))


def fmt() -> None:
    export(False)
    for key, e in images().items():
        im = pngio.Image(_png(key))
        assert im.ctype == 3 and im.w == 8 * e['width'], _png(key)
        label = key.replace('/', '_')
        w = asmout.Writer().raw(asmout.header('tile_images.py'))
        pal_first = 'palette' in e and e['palette'] < e['tiles']
        if 'palette' in e:
            pal = bitcorr.apply(_png(key)[:-4] + '.bitcorr', [bgr(*c) for c in im.palette[:e['colors']]])
            pw = asmout.Writer().label(label + '_pal').hwords(pal)
            if e['palette_apart']:   # its own include, at the palette's place
                asmout.write_file(paths.generated(key + '_palette.S'),
                                  asmout.header('tile_images.py') + pw.text())
            elif pal_first:
                w.raw(pw.text())
        out = bytearray()
        for t in range(e['count']):
            vals = [im.value((t % e['width']) * 8 + i % 8, (t // e['width']) * 8 + i // 8)[0] for i in range(64)]
            if e['bpp'] == 8:
                out += bytes(vals)
            else:
                assert max(vals) < 16, f'{_png(key)}: color index beyond 15'
                out += bytes(vals[i] | vals[i + 1] << 4 for i in range(0, 64, 2))
        rel = key + f".{e['bpp']}bpp"
        bin_path = os.path.join(paths.ROOT, 'tmp', 'gfx', rel)
        os.makedirs(os.path.dirname(bin_path), exist_ok=True)
        with open(bin_path, 'wb') as f:
            f.write(out)
        if e.get('sized'):
            w.label(label).words([len(out)]).raw(f'    .incbin "{rel}"').balign(16)
        else:
            w.label(label).raw(f'    .incbin "{rel}"')
        if 'palette' in e and not pal_first and not e['palette_apart']:
            w.raw(pw.text())
        asmout.write_file(paths.generated(key + '.S'), w.text())
    ldruns.write('tile_images')


if __name__ == '__main__':
    if sys.argv[1] == 'export':
        export('--force' in sys.argv)
    else:
        fmt()
