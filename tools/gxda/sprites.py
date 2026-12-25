"""OBJ sprite layouts: the frame/animation data passed to F_080E4618.

Layout (all offsets relative to the structure they sit in):
  header   u32 frames, u32 anims, u32 palette, u32 tiles   (offsets from the
           header; palette/tiles are 0 when the caller preloads VRAM)
  frames   u16 count, u16 0, u32 offset per frame (from the frame table)
  frame    u8 n, 3 bytes, n objects of 8 bytes:
             u8 tile column, u8 tile row (in the 32-tile-wide OBJ VRAM,
             from the caller's tile base), s16 x, s16 y, u16 attr
             attr bits 0-1 flip (h, v), 4-7 shape/size, 8-11 palette
             (used when the sprite's palette-per-object flag is set)
  anims    u16 count, u16 0, u32 offset per animation (from the anim table)
  anim     u8 n, 3 bytes, n steps of {u16 frame, u16 duration}
F_080E487C draws a frame's objects last to first.  See
docs/RE/research/sprite_layouts.md.

Editable form: JSON (frames as object lists, anims as step lists); pack()
rebuilds the exact bytes.
"""

import struct

from gxda import rom

# attr bits 4-7 -> object size in tiles (w, h), from F_080E487C's switch
SIZES = {0x0: (1, 1), 0x1: (2, 1), 0x2: (1, 2), 0x4: (2, 2), 0x5: (4, 1), 0x6: (1, 4),
         0x8: (4, 4), 0x9: (4, 2), 0xA: (2, 4), 0xC: (8, 8), 0xD: (8, 4), 0xE: (4, 8)}
SIZE_CODE = {f'{w * 8}x{h * 8}': c for c, (w, h) in SIZES.items()}


def _table(data: bytes, at: int) -> list[int]:
    n, pad = struct.unpack_from('<HH', data, at)
    assert pad == 0, f'table at +0x{at:X}: pad {pad}'
    return [at + o for o in struct.unpack_from(f'<{n}I', data, at + 4)]


def _obj(raw: tuple) -> dict:
    col, row, x, y, attr = raw
    w, h = SIZES[attr >> 4 & 15]
    o = {'tile': [col, row], 'x': x, 'y': y, 'size': f'{w * 8}x{h * 8}'}
    if attr & 3:
        o['flip'] = 'h' * (attr & 1) + 'v' * (attr >> 1 & 1)
    if attr >> 8:
        o['pal'] = attr >> 8
    assert attr & 0xC == 0, f'unknown attr bits {attr:#x}'
    return o


def parse(off: int, size: int = 0x10000, region=None) -> dict:
    """Layout at file offset `off` as an editable dict (+ 'size' in bytes)."""
    region = region or rom.current_region()
    data = rom.read_region(region, off, size)
    hdr = struct.unpack_from('<4I', data, 0)
    assert hdr[2] == hdr[3] == 0, f'0x{off:X}: layouts with their own palette/tiles not handled yet'
    frames, anims, end = [], [], 0
    for at in _table(data, hdr[0]):
        n = data[at]
        assert data[at + 1:at + 4] == b'\0\0\0'
        frames.append([_obj(struct.unpack_from('<BBhhH', data, at + 4 + 8 * k)) for k in range(n)])
        end = max(end, at + 4 + 8 * n)
    for at in _table(data, hdr[1]):
        n = data[at]
        steps = [list(struct.unpack_from('<HH', data, at + 4 + 4 * k)) for k in range(n)]
        anims.append({'head': list(data[at + 1:at + 4]), 'steps': steps} if any(data[at + 1:at + 4])
                     else {'steps': steps})
        end = max(end, at + 4 + 4 * n)
    return {'frames': frames, 'anims': anims, 'size': end}


def _attr(o: dict) -> int:
    flip = o.get('flip', '')
    return SIZE_CODE[o['size']] << 4 | ('h' in flip) | ('v' in flip) << 1 | o.get('pal', 0) << 8


def pack(lay: dict) -> bytes:
    """Bytes of a layout: header, frame table, frames, anim table, anims."""
    frames = [struct.pack('<B3x', len(f)) + b''.join(
        struct.pack('<BBhhH', *o['tile'], o['x'], o['y'], _attr(o)) for o in f) for f in lay['frames']]
    anims = [bytes([len(a['steps']), *a.get('head', [0, 0, 0])])
             + b''.join(struct.pack('<HH', *s) for s in a['steps']) for a in lay['anims']]

    def table(blobs):
        offs, pos = [], 4 + 4 * len(blobs)
        for b in blobs:
            offs.append(pos)
            pos += len(b)
        return struct.pack(f'<HH{len(blobs)}I', len(blobs), 0, *offs) + b''.join(blobs)
    ft, at = table(frames), table(anims)
    return struct.pack('<4I', 16, 16 + len(ft), 0, 0) + ft + at


def to_cdata(label: str, lay: dict):
    """CData object with the layout's exact bytes under `label`."""
    from gxda import cdata
    return cdata.CData().label(label).bytes(pack(lay))


def asm(label: str, lay: dict) -> list[str]:
    """Assembly for a layout, offsets as local-label differences; bytes == pack()."""
    nf, na, loc = len(lay['frames']), len(lay['anims']), f'.L{label}'
    lines = [f'{label}:', f'    .word {loc}_frames - {label}, {loc}_anims - {label}, 0, 0',
             f'{loc}_frames:', f'    .hword {nf}, 0']
    lines += [f'    .word {loc}_f{k} - {loc}_frames' for k in range(nf)]
    for k, f in enumerate(lay['frames']):
        lines += [f'{loc}_f{k}:', f'    .byte {len(f)}, 0, 0, 0']
        for o in f:
            lines += [f'    .byte {o["tile"][0]}, {o["tile"][1]}',
                      f'    .hword {o["x"]}, {o["y"]}, 0x{_attr(o):04X}   @ {o["size"]}']
    lines += [f'{loc}_anims:', f'    .hword {na}, 0']
    lines += [f'    .word {loc}_a{k} - {loc}_anims' for k in range(na)]
    for k, a in enumerate(lay['anims']):
        lines += [f'{loc}_a{k}:', f'    .byte {", ".join(map(str, [len(a["steps"]), *a.get("head", [0, 0, 0])]))}']
        lines += [f'    .hword {s[0]}, {s[1]}   @ frame, duration' for s in a['steps']]
    return lines


# darkFunction Editor (https://github.com/darkFunction/darkFunction-Editor)
# form, as used by DSVEdit for the same kind of data:
#   <asset>.sprites  the sheet PNG as is + one named rectangle per piece
#                    c<col>_r<row>_<w>x<h>[_p<pal>] (pal = per-object palette)
#   <asset>.anim     one <anim> per animation, one <cell> per step (delay =
#                    duration in game frames); a cell's <spr>s are the frame's
#                    objects (x/y = piece center; z = depth, 0 in front: the
#                    game puts the frame's last object first in OAM).
# The first animation, "_frames", is the frame table: one cell per frame,
# in order (keeps unused and duplicate frames).  Animation steps are matched
# to frames by content; an animation that uses a later copy of a duplicated
# frame is named "<n> frames <i> <i> ..." with its steps' frame indices.
DF_FRAMES = '_frames'


def _piece(o: dict) -> str:
    return f'c{o["tile"][0]}_r{o["tile"][1]}_{o["size"]}' + (f'_p{o["pal"]}' if 'pal' in o else '')


def to_darkfunction(lay: dict, image: str, w: int, h: int, sprites_name: str) -> tuple[str, str]:
    """(.sprites, .anim) XML text for a layout drawn from sheet `image`
    (path relative to the .sprites file, named `sprites_name`)."""
    from xml.sax.saxutils import quoteattr as q
    assert not any('head' in a for a in lay['anims']), 'animation head bytes have no darkFunction slot'
    defs = {}
    for f in lay['frames']:
        for o in f:
            defs[_piece(o)] = o
    spr = [f'<img name={q(image)} w="{w}" h="{h}">', ' <definitions>', '  <dir name="/">']
    for name, o in defs.items():
        pw, ph = (int(v) for v in o['size'].split('x'))
        spr.append(f'   <spr name="{name}" x="{o["tile"][0] * 8}" y="{o["tile"][1] * 8}" w="{pw}" h="{ph}"/>')
    spr += ['  </dir>', ' </definitions>', '</img>']

    def cell(i, k, delay):
        out = [f'  <cell index="{i}" delay="{delay}">']
        objs = lay['frames'][k]
        for z, o in zip(range(len(objs) - 1, -1, -1), objs):
            pw, ph = (int(v) for v in o['size'].split('x'))
            fl = o.get('flip', '')
            out.append(f'   <spr name="/{_piece(o)}" x="{o["x"] + pw // 2}" y="{o["y"] + ph // 2}" z="{z}"'
                       f' flipH="{int("h" in fl)}" flipV="{int("v" in fl)}"/>')
        return out + ['  </cell>']
    first = {}
    for k, f in enumerate(lay['frames']):
        first.setdefault(repr(f), k)
    anim = [f'<animations spriteSheet={q(sprites_name)} ver="1.2">', f' <anim name="{DF_FRAMES}" loops="0">']
    for k in range(len(lay['frames'])):
        anim += cell(k, k, 1)
    anim.append(' </anim>')
    for a, an in enumerate(lay['anims']):
        steps = [k for k, _ in an['steps']]
        name = str(a)
        if any(first[repr(lay['frames'][k])] != k for k in steps):
            name += ' frames ' + ' '.join(map(str, steps))
        anim.append(f' <anim name="{name}" loops="0">')
        for i, (k, dur) in enumerate(an['steps']):
            anim += cell(i, k, dur)
        anim.append(' </anim>')
    anim.append('</animations>')
    return '\n'.join(spr) + '\n', '\n'.join(anim) + '\n'


def from_darkfunction(sprites_xml: str, anim_xml: str) -> dict:
    """Layout from darkFunction .sprites + .anim XML text."""
    import re
    import xml.etree.ElementTree as ET
    rects = {}

    def walk(node, path):
        for c in node:
            if c.tag == 'dir':
                walk(c, path + c.get('name').strip('/') + '/' if c.get('name') != '/' else path)
            elif c.tag == 'spr':
                rects[path + c.get('name')] = c
    walk(ET.fromstring(sprites_xml).find('definitions'), '/')

    def obj(s):
        r = rects[s.get('name')]
        x, y, w, h = (int(r.get(k)) for k in 'xywh')
        assert x % 8 == 0 and y % 8 == 0 and f'{w}x{h}' in SIZE_CODE, f'bad piece {s.get("name")}: {x},{y} {w}x{h}'
        o = {'tile': [x // 8, y // 8], 'x': int(s.get('x')) - w // 2, 'y': int(s.get('y')) - h // 2, 'size': f'{w}x{h}'}
        fl = 'h' * int(s.get('flipH', 0)) + 'v' * int(s.get('flipV', 0))
        if fl:
            o['flip'] = fl
        m = re.search(r'_p(\d+)$', s.get('name'))
        if m:
            o['pal'] = int(m.group(1))
        return o

    def frame(c):
        return [obj(s) for s in sorted(c.findall('spr'), key=lambda s: -int(s.get('z', 0)))]
    anims = ET.fromstring(anim_xml).findall('anim')
    assert anims and anims[0].get('name') == DF_FRAMES, f'first animation must be {DF_FRAMES}'
    frames = [frame(c) for c in anims[0].findall('cell')]
    out = []
    for a in anims[1:]:
        cells = a.findall('cell')
        named = a.get('name', '').split(' frames ')
        idx = [int(i) for i in named[1].split()] if len(named) == 2 else []
        steps = []
        for i, c in enumerate(cells):
            f = frame(c)
            if i < len(idx) and len(idx) == len(cells) and idx[i] < len(frames) and frames[idx[i]] == f:
                k = idx[i]
            elif f in frames:
                k = frames.index(f)
            else:               # a pose edited in this animation: new frame
                k = len(frames)
                frames.append(f)
            steps.append([k, int(c.get('delay'))])
        out.append({'steps': steps})
    return {'frames': frames, 'anims': out}
