#!/usr/bin/env python3
"""Palette variants of one-bank scenes: animation steps as animated PNGs
(one frame per palette), recolors as one static PNG with the copies side
by side (one copy per palette); only the colors change.

src/data/scene_palette_steps.jsonc maps a label to a block of consecutive
palettes {at, count | names, scenes}:
  - "count" + "per_file": numbered steps; every scene listed in "scenes"
    (value "all") gets <stem>_steps_<g>.png with per_file frames each;
  - "names": named palettes; "scenes" maps each scene stem to the names
    drawn on it, giving <stem>_palettes.png with one frame per name.
Frame k is drawn in palette block k (colors 16k..16k+15).  The rebuild
takes each palette from its frame's block (the first file that shows it)
and checks the pixels of every frame match frame 0.  Palette bit 15 is
kept in each PNG's gXPh chunk.  Output: <label>.S with the block in ROM
order (labels <label> and <label>_<name>).

  python3 tools/scene_palette_steps.py export [--force]
  python3 tools/scene_palette_steps.py format"""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, card_frames, cdata, jsonc, paths, pngio, rom  # noqa: E402
from gxda.scenes import bgr, rgb  # noqa: E402

REGISTRY = os.path.join(paths.DATA_DIR, 'scene_palette_steps.jsonc')


def registry() -> dict:
    out = {label: dict(e, at=int(e['at'], 16)) for label, e in jsonc.load_jsonc(REGISTRY).items()}
    for e in out.values():
        if e.get('names_from') == 'card_frames':
            e.update(names=card_frames.palette_names(e), scenes=card_frames.scenes())
    return out


def files(e: dict) -> list:
    """[(png path, [palette index per frame])]"""
    out = []
    for stem, use in e['scenes'].items():
        base = os.path.join(paths.PNG_DIR, stem)
        if 'names' in e:
            out.append((base + '_palettes.png', [e['names'].index(n) for n in use]))
        else:
            n = e['per_file']
            out += [(f'{base}_steps_{g}.png', list(range(g * n, min(e['count'], (g + 1) * n))))
                    for g in range(-(-e['count'] // n))]
    return out


def _count(e: dict) -> int:
    return len(e['names']) if 'names' in e else e['count']


def _palettes(e: dict) -> list:
    return [list(struct.unpack('<16H', rom.read(e['at'] + 32 * k, 32))) for k in range(_count(e))]


def _scene(path: str) -> str:
    """The scene PNG a variants file belongs to."""
    base = path[:-len('_palettes.png')] if path.endswith('_palettes.png') else path.rsplit('_steps_', 1)[0]
    return base + '.png'


def export(force: bool) -> None:
    for label, e in registry().items():
        pals = _palettes(e)
        for path, idx in files(e):
            if os.path.exists(path) and not force:
                continue
            scene = pngio.Image(_scene(path))
            assert scene.ctype == 3, path
            nib = bytes(scene.value(x, y)[0] & 15 for y in range(scene.h) for x in range(scene.w))
            frames = [bytes(16 * k + v if v else 0 for v in nib) for k in range(len(idx))]
            flat_words = [c for i in idx for c in pals[i]]
            pal = [rgb(c) for c in flat_words]
            high_bits = pngio.pack_high_bits(flat_words)
            if 'names' in e:    # static recolors, side by side
                w = scene.w
                px = b''.join(f[y * w:(y + 1) * w] for y in range(scene.h) for f in frames)
                pngio.write_indexed(path, w * len(frames), scene.h, px, pal,
                                    transparent=range(0, len(pal), 16), high_bits=high_bits)
            else:
                pngio.write_apng_indexed(path, scene.w, scene.h, frames, pal, [(1, 15)] * len(frames),
                                         transparent=range(0, len(pal), 16), high_bits=high_bits)


def build(e: dict) -> list:
    pals = [None] * _count(e)
    for path, idx in files(e):
        if 'names' in e:
            im = pngio.Image(path)
            assert im.w % len(idx) == 0, f'{path}: width is not {len(idx)} copies'
            w = im.w // len(idx)
            views = [(im, k * w, w) for k in range(len(idx))]
        else:
            ims = pngio.read_apng_frames(path)
            assert len(ims) == len(idx), f'{path}: {len(ims)} frames, expected {len(idx)}'
            views = [(im, 0, im.w) for im in ims]
        im0, x0, w = views[0]
        first = [im0.value(x0 + x, y)[0] & 15 for y in range(im0.h) for x in range(w)]
        for k, ((im, x0, w), i) in enumerate(zip(views, idx)):
            for y in range(im.h):
                for x in range(w):
                    v = im.value(x0 + x, y)[0]
                    assert v & 15 == first[y * w + x] and (not v & 15 or v >> 4 == k), \
                        f'{path}: copy {k} changes pixels or leaves palette block {k} at ({x}, {y})'
            if pals[i] is None:
                pals[i] = [im.palette_word(16 * k + c) for c in range(16)]
    assert all(p is not None for p in pals), 'a palette is drawn on no scene'
    return pals


def fmt() -> None:
    export(False)
    for label, e in registry().items():
        w = cdata.CData().label(label)
        for k, p in enumerate(build(e)):
            if 'names' in e:
                w.label(f'{label}_{e["names"][k]}')
            w.hwords16(p)
        asmout.write_file(paths.generated(f'c_src/{label}.c'),
                          w.render('scene_palette_steps.py'))


if __name__ == '__main__':
    if sys.argv[1] == 'export':
        export('--force' in sys.argv)
    else:
        fmt()
