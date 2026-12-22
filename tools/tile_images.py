#!/usr/bin/env python3
"""Plain tile pictures listed in src/data/tile_images.jsonc: tiles in
row-major order at a fixed width, no map.

  python3 tools/tile_images.py export [--force] -> src/png/<key>.png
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

from gxda import asmout, cdata, jsonc, ldruns, paths, pngio, region_offsets, rom  # noqa: E402
from gxda.scenes import rgb  # noqa: E402

REGISTRY = os.path.join(paths.DATA_DIR, 'tile_images.jsonc')


def _region_arg():
    a = sys.argv[1:]
    return a[a.index('--region') + 1] if '--region' in a else None

def _base_images() -> dict:
    out = {}
    for key, e in jsonc.load_jsonc(REGISTRY).items():
        e = dict(e, tiles=int(e['tiles'], 16))
        for k in ('palette', 'view_palette'):
            if k in e:
                e[k] = int(e[k], 16)
        out[key] = e
    return out


def images(region=None) -> dict:
    region = region or rom.current_region()
    out = {}
    offs = region_offsets.offsets_for(region)
    for key, e in _base_images().items():
        e = dict(e)
        for k in ('tiles', 'palette', 'view_palette'):
            if k in e:
                e[k] = offs.map_offset(e[k])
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
        out.append((start, 'c/' + key, 'tiles', e.get('run')))
        if 'palette' in e and e['palette_apart']:
            out.append((e['palette'], f'c/{key}_palette', 'palette', e.get('run')))
    return out


def _png(key: str, region=None) -> str:
    root = os.path.join(paths.PNG_DIR, 'regions', region) if region else paths.PNG_DIR
    return os.path.join(root, key + '.png')


def _differs(region: str, key: str) -> bool:
    base = rom.base_region()
    usa, rge = images(base)[key], images(region)[key]
    ts = 8 * usa['bpp']
    pal_key = 'palette' if 'palette' in usa else 'view_palette'
    us = rom.read_region(base, usa['tiles'], ts * usa['count']) + rom.read_region(base, usa[pal_key], 2 * usa['colors'])
    rg = rom.read_region(region, rge['tiles'], ts * rge['count']) + \
        rom.read_region(region, rge[pal_key], 2 * rge['colors'])
    return us != rg


def export(force: bool, region=None) -> None:
    out_region = region
    region = region or rom.current_region()
    base = rom.base_region()
    for key, e in images(region).items():
        png = _png(key, out_region)
        if out_region and region != base and not _differs(region, key):
            continue
        if not force and os.path.exists(png):
            continue
        ts = 8 * e['bpp']
        data = rom.read_region(region, e['tiles'], ts * e['count'])
        pal = struct.unpack(f"<{e['colors']}H", rom.read_region(region, e.get('palette', e.get('view_palette')), 2 * e['colors']))
        w = e['width']
        width, height = 8 * w, 8 * -(-e['count'] // w)
        px = bytearray(width * height)
        for t in range(e['count']):
            tile = data[t * ts:(t + 1) * ts]
            for i in range(64):
                v = tile[i] if e['bpp'] == 8 else tile[i // 2] >> 4 * (i & 1) & 15
                px[((t // w) * 8 + i // 8) * width + (t % w) * 8 + i % 8] = v
        os.makedirs(os.path.dirname(png), exist_ok=True)
        pngio.write_indexed(png, width, height, bytes(px), [rgb(c) for c in pal],
                            transparent=[0] if e.get('transparent') else (),
                            high_bits=pngio.pack_high_bits(pal) if 'palette' in e else b'')


def fmt(region=None) -> None:
    out_region = region
    src_region = region or rom.current_region()
    if not out_region:
        export(False, None)
    base = rom.base_region()
    for key, e in images(src_region).items():
        png = _png(key, out_region)
        if out_region and src_region != base and not os.path.exists(png):
            continue
        im = pngio.Image(png)
        assert im.ctype == 3 and im.w == 8 * e['width'], png
        label = key.replace('/', '_')
        pal_first = 'palette' in e and e['palette'] < e['tiles']
        pal = [im.palette_word(i) for i in range(e['colors'])] if 'palette' in e else []
        out_dir = os.path.join('regions', out_region, 'c_src') if out_region else 'c_src'
        if 'palette' in e and e['palette_apart']:
            pc = cdata.CData().label(label + '_pal').hwords16(pal)
            asmout.write_file(paths.generated(f'{out_dir}/{key}_palette.c'),
                              pc.render('tile_images.py'))
        out = bytearray()
        for t in range(e['count']):
            vals = [im.value((t % e['width']) * 8 + i % 8, (t // e['width']) * 8 + i // 8)[0] for i in range(64)]
            if e['bpp'] == 8:
                out += bytes(vals)
            else:
                assert max(vals) < 16, f'{png}: color index beyond 15'
                out += bytes(vals[i] | vals[i + 1] << 4 for i in range(0, 64, 2))
        rel = key + f".{e['bpp']}bpp"
        bin_path = os.path.join(paths.ROOT, 'tmp', 'gfx', 'regions', out_region, rel) if out_region else os.path.join(paths.ROOT, 'tmp', 'gfx', rel)
        os.makedirs(os.path.dirname(bin_path), exist_ok=True)
        with open(bin_path, 'wb') as f:
            f.write(out)
        cd = cdata.CData()
        if 'palette' in e and not e['palette_apart'] and pal_first:
            cd.label(label + '_pal').hwords16(pal)
        if e.get('sized'):
            cd.label(label).words32([len(out)]).bytes(out).balign(16)
        else:
            cd.label(label).bytes(out)
        if 'palette' in e and not e['palette_apart'] and not pal_first:
            cd.label(label + '_pal').hwords16(pal)
        asmout.write_file(paths.generated(f'{out_dir}/{key}.c'),
                          cd.render('tile_images.py'))
    if not out_region:
        ldruns.write('tile_images')


if __name__ == '__main__':
    reg = _region_arg()
    if 'export' in sys.argv:
        export('--force' in sys.argv, reg)
    else:
        fmt(reg)
