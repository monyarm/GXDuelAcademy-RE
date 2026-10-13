#!/usr/bin/env python3
"""Previews (not build inputs) in tmp/review/:
  sprites/<asset>.png              every frame of each sprite layout of
                                   src/data/ui_gfx.jsonc
  animations/<asset>_<n>.png       animated PNG of each layout animation
                                   (step durations in game frames, 60 fps)

The layout (src/png/<dir>/<asset>.sprites + .anim) draws pieces of the
asset's sheet image, shown with its first palette."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, pngio, sprites, ui_gfx  # noqa: E402

OUT = os.path.join(paths.ROOT, 'tmp', 'review', 'sprites')
ANIM = os.path.join(paths.ROOT, 'tmp', 'review', 'animations')
COLUMNS = 4


def sheet(stem: str) -> tuple[dict, list]:
    """(x, y) -> pixel index of a sheet image, palette."""
    im = pngio.Image(os.path.join(paths.PNG_DIR, stem + '.png'))
    return {(x, y): im.value(x, y)[0] for y in range(im.h) for x in range(im.w)}, im.palette


def draw(frame: list, src: dict) -> dict:
    """Composed frame: (x, y) -> index; objects painted first to last."""
    out = {}
    for o in frame:
        w, h = (int(v) for v in o['size'].split('x'))
        flip = o.get('flip', '')
        for y in range(h):
            for x in range(w):
                v = src.get((o['tile'][0] * 8 + x, o['tile'][1] * 8 + y), 0)
                if v:
                    out[o['x'] + (w - 1 - x if 'h' in flip else x), o['y'] + (h - 1 - y if 'v' in flip else y)] = v
    return out


def bounds(frames: list) -> tuple:
    pts = [p for f in frames for p in f] or [(0, 0)]
    x0, y0 = min(p[0] for p in pts), min(p[1] for p in pts)
    return x0, y0, max(p[0] for p in pts) - x0 + 1, max(p[1] for p in pts) - y0 + 1


def write_anims(name: str, lay: dict, frames: list, pal: list) -> None:
    x0, y0, w, h = bounds(frames)
    for a, an in enumerate(lay['anims']):
        pics = []
        for k, _ in an['steps']:
            px = bytearray(w * h)
            for (x, y), v in frames[k].items():
                px[(y - y0) * w + x - x0] = v
            pics.append(bytes(px))
        pngio.write_apng_indexed(os.path.join(ANIM, f'{name}_{a}.png'), w, h, pics,
                                 (pal + [(0, 0, 0)] * 16)[:16], [(max(1, d), 60) for _, d in an['steps']],
                                 transparent=[0])


def write(name: str, frames: list, pal: list) -> None:
    pts = [p for f in frames for p in f] or [(0, 0)]
    x0, y0 = min(p[0] for p in pts), min(p[1] for p in pts)
    fw, fh = max(p[0] for p in pts) - x0 + 2, max(p[1] for p in pts) - y0 + 2
    cols = min(COLUMNS, len(frames))
    w, h = cols * fw, -(-len(frames) // cols) * fh
    px = bytearray(w * h)
    for k, f in enumerate(frames):
        ox, oy = k % cols * fw - x0, k // cols * fh - y0
        for (x, y), v in f.items():
            px[(oy + y) * w + ox + x] = v
    pngio.write_indexed(os.path.join(OUT, name + '.png'), w, h, bytes(px),
                        (pal + [(0, 0, 0)] * 16)[:16], transparent=[0])


def main() -> int:
    os.makedirs(OUT, exist_ok=True)
    os.makedirs(ANIM, exist_ok=True)
    assets = ui_gfx.load()
    for name, d in assets.items():
        bases = [(name, os.path.join(paths.PNG_DIR, d['dir'], name))] if d['layout'] is not None else []
        if d['group']:
            bases += [(f'{name}_{i}', os.path.join(paths.PNG_DIR, d['dir'], name, str(i)))
                      for i in range(1, len(d['group']['layouts']) + 1)]
        if not bases:
            continue
        src, pal = sheet(d['image'])
        for out_name, base in bases:
            lay = sprites.from_darkfunction(open(base + '.sprites').read(), open(base + '.anim').read())
            frames = [draw(f, src) for f in lay['frames']]
            write(out_name, frames, pal)
            write_anims(out_name, lay, frames, pal)
    return 0


if __name__ == '__main__':
    sys.exit(main())
