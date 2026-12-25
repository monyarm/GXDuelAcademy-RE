"""Tiled scenes: palette + 4bpp tiles + screen map, three counted sections.

Each count is a u16 stored four times (the repeats double as a header
check):
  N x4, N BGR555 palette words
  T x4, T 4bpp tiles (32 bytes each)
  P x4, P {u16 src, u16 dst} screen-map pairs
src encodes the screen cell (low 6 bits column, minus 32 if > 31; high
byte row group); dst = tile index (bits 0-9), hflip (10), vflip (11),
palette bank (12-15).  See docs/RE/research/card_pile_backgrounds.md.

Editable form: the composed screen as an 8-bit palette PNG (index =
bank * 16 + pixel; every bank's color 0 transparent) plus JSON with the
exact map pairs, tiles not visible on screen, and palette high bits.
Scenes are declared in the ROM layout itself: src/linker.ld entries
`tmp/obj/<dir>/<name>.o(.rom)   /* @ 0xOFFSET */` or `.include "<dir>/<name>.S"
@ 0xOFFSET` lines in a data source (any folder, subfolders allowed), where the
comment gives the scene's file
offset for extraction.  Entry stems keep the folder ("ui/pda/ui_1");
labels are scene_ + the path, minus a leading ui/fx/sprites/scenes folder
("scene_pda_ui_1", "scene_card_rotation_back").  An offset holding a
frame-pointer table immediately followed by its first frame is an
animation, exported as one animated PNG.
"""

import os
import re
import struct

from gxda import jsonc, paths, pngio, region_offsets, rom

LAYOUT = paths.LINKER_SCRIPT
LAYOUT_PARTS = paths.layout_files()   # the linker script and the data sources
TABLES_JSON = os.path.join(paths.DATA_DIR, 'scene_tables.jsonc')
SCENE_LINE = re.compile(r'^\s*(?:\.include\s+"(\w+/[^"]+)\.S"\s*@|tmp/obj/(?!c/)(\w+/[^ (]+)\.o\(\.rom\)\s*/\*\s*@|'
                        r'tmp/obj/c/((?:ui|fx|sprites|scenes|card_rotation)/[^ (]+)\.o\(\.rom\)\s*/\*\s*@)'
                        r'\s*(0x[0-9A-Fa-f]+)(\s+8bpp)?', re.M)
CATEGORIES = ('ui', 'fx', 'sprites', 'scenes')   # top folders left out of labels
SCREEN_W = 32          # cells per screen row
MAGENTA = (255, 0, 255)


def declared() -> list[tuple[str, int, int]]:
    """(name, file offset, bpp) for every scene include of the layout; an
    "8bpp" after the offset marks a 256-color scene (64-byte tiles, no
    palette banks)."""
    return [(m.group(1) or m.group(2) or m.group(3), int(m.group(4), 16), 8 if m.group(5) else 4)
            for part in LAYOUT_PARTS for m in SCENE_LINE.finditer(open(part).read())]


def _count(data: bytes, pos: int) -> int:
    n = struct.unpack_from('<4H', data, pos)
    assert len(set(n)) == 1, f'bad section header at +0x{pos:X}: {n}'
    return n[0]


def _read(region, off: int, size: int) -> bytes:
    region = region or rom.current_region()
    return rom.read_region(region, off, size)


def parse(off: int, bpp: int = 4, region=None) -> dict:
    region = region or rom.current_region()
    ts = 8 * bpp            # tile bytes
    data = _read(region, off, 8)
    pal_n = _count(data, 0)
    data = _read(region, off, 16 + pal_n * 2)
    tile_n = _count(data, 8 + pal_n * 2)
    tiles_at = 16 + pal_n * 2
    data = _read(region, off, tiles_at + tile_n * ts + 8)
    pair_n = _count(data, tiles_at + tile_n * ts)
    size = tiles_at + tile_n * ts + 8 + pair_n * 4
    data = _read(region, off, size)
    return dict(pal=list(struct.unpack_from(f'<{pal_n}H', data, 8)),
                tiles=[data[tiles_at + ts * t:tiles_at + ts * (t + 1)] for t in range(tile_n)],
                pairs=[list(p) for p in struct.iter_unpack('<2H', data[size - pair_n * 4:])],
                size=size, bpp=bpp)


def anim_frames(table: int, region=None) -> list[int] | None:
    """Frame offsets if `table` is an animation: a pointer table immediately
    followed by its first frame (which gives the frame count); else None."""
    region = region or rom.current_region()
    first = struct.unpack('<I', _read(region, table, 4))[0] - paths.ROM_BASE
    n = (first - table) // 4
    if not (2 <= n <= 256 and first == table + 4 * n):
        return None
    return [p - paths.ROM_BASE for p in struct.unpack(f'<{n}I', _read(region, table, 4 * n))]


def _cell(src: int) -> int:
    col = src & 0x3F
    col -= 32 if col > 31 else 0
    return col | (src & 0xFF00) >> 3


def cells(pairs: list) -> dict:
    """Screen cell -> dst word; later pairs overwrite earlier ones."""
    out = {}
    for src, dst in pairs:
        out[_cell(src)] = dst
    return out


def _pixel(tile: bytes, x: int, y: int) -> int:
    if len(tile) == 64:     # 8bpp
        return tile[y * 8 + x]
    b = tile[(y * 8 + x) // 2]
    return b >> 4 if x & 1 else b & 15


def compose(s: dict) -> tuple[int, int, bytes]:
    """(width, height, palette-index pixels) of the composed screen."""
    cl = cells(s['pairs'])
    rows = (max(cl) // SCREEN_W + 1) if cl else 1
    w, h = SCREEN_W * 8, rows * 8
    px = bytearray(w * h)
    for pos, dst in cl.items():
        t, hf, vf, bank = dst & 0x3FF, dst >> 10 & 1, dst >> 11 & 1, dst >> 12
        if t >= len(s['tiles']):
            continue
        for y in range(8):
            for x in range(8):
                v = _pixel(s['tiles'][t], 7 - x if hf else x, 7 - y if vf else y)
                px[((pos // SCREEN_W) * 8 + y) * w + (pos % SCREEN_W) * 8 + x] = \
                    v if s.get('bpp') == 8 else bank * 16 + v
    return w, h, bytes(px)


def content_box(w: int, h: int, px: bytes, bpp: int = 4) -> tuple:
    """(left, top, right, bottom) in pixels of the non-transparent area,
    rounded out to whole 8x8 cells (empty image -> one cell)."""
    mask = 255 if bpp == 8 else 15      # color 0 of the palette / each bank
    xs = [i % w for i, v in enumerate(px) if v & mask]
    ys = [i // w for i, v in enumerate(px) if v & mask]
    if not xs:
        return (0, 0, 8, 8)
    return (min(xs) // 8 * 8, min(ys) // 8 * 8,
            -(-(max(xs) + 1) // 8) * 8, -(-(max(ys) + 1) // 8) * 8)


def _inside(pos: int, box: tuple) -> bool:
    x, y = (pos % SCREEN_W) * 8, (pos // SCREEN_W) * 8
    return box[0] <= x < box[2] and box[1] <= y < box[3]


def visible_tiles(s_pairs: list, tile_n: int, box: tuple) -> dict:
    """Tile index -> (cell, dst) of its first use inside the kept box."""
    out = {}
    for pos, dst in sorted(cells(s_pairs).items()):
        t = dst & 0x3FF
        if t < tile_n and t not in out and _inside(pos, box):
            out[t] = (pos, dst)
    return out


def _crop(w: int, px: bytes, box: tuple) -> bytes:
    return b''.join(px[y * w + box[0]:y * w + box[2]] for y in range(box[1], box[3]))


FULL_SCREEN = (SCREEN_W * 8, 160)


def _trim(w: int, h: int, box: tuple) -> dict:
    """Only what can't be inferred: "screen" when not the full 256x160,
    "trim" left/top when nonzero (right/bottom follow from the image size)."""
    out = {} if (w, h) == FULL_SCREEN else {'screen': [w, h]}
    trim = {k: v for k, v in (('left', box[0]), ('top', box[1])) if v}
    return {**out, **({'trim': trim} if trim else {})}


def _box(side: dict, iw: int, ih: int) -> tuple:
    """Kept area in screen pixels, from the sidecar and the image size."""
    t = side.get('trim', {})
    x, y = t.get('left', 0), t.get('top', 0)
    return (x, y, x + iw, y + ih)


def rgb(c: int) -> tuple:
    return ((c & 31) << 3, (c >> 5 & 31) << 3, (c >> 10 & 31) << 3)


def bgr(r: int, g: int, b: int) -> int:
    return (r >> 3) | (g >> 3) << 5 | (b >> 3) << 10


def export(s: dict, png_path: str) -> dict:
    """Write the composed PNG, trimmed to its content; return the sidecar."""
    w, h, px = compose(s)
    bpp = s.get('bpp', 4)
    box = content_box(w, h, px, bpp)
    used = max(px) + 1 if px else 1
    palette = [rgb(c) for c in s['pal']] + [MAGENTA] * max(0, used - len(s['pal']))
    pngio.write_indexed(png_path, box[2] - box[0], box[3] - box[1], _crop(w, px, box), palette,
                        transparent=[0] if bpp == 8 else range(0, len(palette), 16),
                        high_bits=pngio.pack_high_bits(s['pal']))
    return sidecar(s, w, h, box)


def sidecar(s: dict, w: int, h: int, box: tuple) -> dict:
    """JSON sidecar.  "screen" is the full composed size and "trim" how many
    pixels were cut from each side, so the original placement (e.g. a
    centered character) can be restored."""
    vis = visible_tiles(s['pairs'], len(s['tiles']), box)
    return {**_trim(w, h, box),
            **({'bpp': 8} if s.get('bpp') == 8 else {}),
            'palette_size': len(s['pal']),
            'tile_count': len(s['tiles']),
            'hidden_tiles': {str(t): s['tiles'][t].hex() for t in range(len(s['tiles'])) if t not in vis},
            'pairs': s['pairs']}


def rebuild(png_path: str, side: dict) -> tuple[list, bytes, list]:
    """(palette words, tile bytes, pairs) from the edited PNG + sidecar."""
    im = pngio.Image(png_path)
    return _rebuild(im, png_path, side, 0, 0, 0, im.w, im.h)


def _rebuild(im, png_path: str, side: dict, x0: int, y0: int, base: int,
             iw: int, ih: int) -> tuple[list, bytes, list]:
    assert im.ctype == 3, f'{png_path}: must stay an indexed (palette) PNG'
    n = side['palette_size']
    assert len(im.palette) >= base + n, f'{png_path}: palette shrank below {base + n} colors'
    pal = [im.palette_word(base + i) for i in range(n)]
    tile_n = side['tile_count']
    tiles = [bytes.fromhex(side['hidden_tiles'][str(t)]) if str(t) in side['hidden_tiles'] else None
             for t in range(tile_n)]
    box = _box(side, iw, ih)
    bpp = side.get('bpp', 4)
    for t, (pos, dst) in visible_tiles(side['pairs'], tile_n, box).items():
        hf, vf, bank = dst >> 10 & 1, dst >> 11 & 1, dst >> 12
        if bpp == 8:
            tile = bytearray(64)
            for y in range(8):
                for x in range(8):
                    tile[(7 - y if vf else y) * 8 + (7 - x if hf else x)] = im.value(
                        x0 + (pos % SCREEN_W) * 8 - box[0] + x, y0 + (pos // SCREEN_W) * 8 - box[1] + y)[0] - base
            tiles[t] = bytes(tile)
            continue
        nib = [0] * 64
        for y in range(8):
            for x in range(8):
                v = im.value(x0 + (pos % SCREEN_W) * 8 - box[0] + x,
                             y0 + (pos // SCREEN_W) * 8 - box[1] + y)[0] - base
                assert 0 <= v and v >> 4 == bank, (f'{png_path}: cell {pos} uses colors outside '
                                                   f'palette bank {bank} (index {v + base})')
                nib[(7 - y if vf else y) * 8 + (7 - x if hf else x)] = v & 15
        tiles[t] = bytes(nib[i] | nib[i + 1] << 4 for i in range(0, 64, 2))
    return pal, b''.join(tiles), side['pairs']


def name(stem: str) -> str:
    """Stem without its category folder, '/' as '_'."""
    top, rest = stem.split('/', 1)
    return (rest if top in CATEGORIES else stem).replace('/', '_')


def _entry(stem: str, off: int, label: str = None, bpp: int = 4, region=None) -> dict:
    frames = anim_frames(off, region) if bpp == 4 else None
    return dict(stem=stem, label=label or 'scene_' + name(stem),
                table=off if frames else None, frames=frames or [off], bpp=bpp)


def tables(region=None) -> dict:
    """Scene root tables from src/data/scene_tables.jsonc:
    name -> (root offset, [entries in table order])."""
    from gxda import slug
    region = region or rom.current_region()
    out = {}
    offs = region_offsets.offsets_for(region)
    for name, t in jsonc.load_jsonc(TABLES_JSON).items():
        root = offs.map_offset(int(t['root'], 16))
        names = t['names']
        ptrs = [p - paths.ROM_BASE for p in struct.unpack(f'<{len(names)}I', _read(region, root, 4 * len(names)))]
        nxt = struct.unpack('<I', _read(region, root + 4 * len(names), 4))[0] - paths.ROM_BASE
        assert nxt not in range(min(ptrs), max(ptrs) + 0x40000) or nxt in ptrs, \
            f'{TABLES_JSON}: table {name} seems longer than its {len(names)} names'
        if 'dir' in t:      # own folder: <dir>/<name slug>, label scene_<table>_<name slug>
            out[name] = (root, [_entry(f'{t["dir"]}/{st}', p, f'scene_{name}_{st}', region=region)
                                for st, p in zip(slug.unique_slugs(names), ptrs)])
        else:
            out[name] = (root, [_entry(f'scenes/{st}', p, region=region)
                                for st, p in zip(slug.unique_slugs(names, prefix=name), ptrs)])
    return out


def _entry_frames(e: dict, region=None) -> list[dict]:
    return [parse(off, e['bpp'], region) for off in e['frames']]


def _entry_size(e: dict, frames: list[dict]) -> int:
    # animation entries start with a pointer table followed by their frames
    base = e['table'] if e['table'] is not None else e['frames'][0]
    return max(off + fr['size'] for off, fr in zip(e['frames'], frames)) - base


def declared_entries(region=None) -> list[dict]:
    """Scenes/animations included individually by the layout."""
    region = region or rom.current_region()
    offs = region_offsets.offsets_for(region)
    entries = sorted(declared(), key=lambda x: x[1])
    out = []
    prev = None   # (target offset, target content size) of the previous declared entry
    for stem, us_off, bpp in entries:
        off = offs.map_offset(us_off)
        e = _entry(stem, off, bpp=bpp, region=region)
        try:
            frames = _entry_frames(e, region)
        except Exception:
            frames = None
        if frames is None and prev is not None:
            # A changed-size preceding scene shifts later objects; its parsed
            # content gives the exact target end.
            off = prev[0] + prev[1]
            e = _entry(stem, off, bpp=bpp, region=region)
            frames = _entry_frames(e, region)
        if frames is None:
            raise ValueError(f'{stem}: cannot parse scene at derived offset 0x{off:X}')
        prev = (off, _entry_size(e, frames))
        out.append(e)
    return out


def entries(region=None) -> list[dict]:
    return declared_entries(region) + [e for _, es in tables(region).values() for e in es]


def _banks(pal_n: int) -> int:
    return -(-pal_n // 16)


def export_sheet(frames: list, png_path: str) -> dict:
    """Animation as an animated PNG: one frame per animation frame, all
    sharing one crop; each frame's palette in its own run of 16-color
    blocks of the shared palette.  The ROM has no timing for these (the
    code sets it); frames are written at 15 fps."""
    comps = [compose(s) for s in frames]
    boxes = [content_box(*c) for c in comps]
    box = (min(b[0] for b in boxes), min(b[1] for b in boxes),
           max(b[2] for b in boxes), max(b[3] for b in boxes))   # shared by all frames
    fw, fh = box[2] - box[0], box[3] - box[1]
    pics, palette, palette_words, sides, base = [], [], [], [], 0
    for s, (cw, ch, cpx) in zip(frames, comps):
        used = max(cpx) + 1
        banks = max(_banks(len(s['pal'])), _banks(used))
        assert base + banks * 16 <= 256, 'animation needs more than 256 colors'
        palette += [rgb(c) for c in s['pal']] + [MAGENTA] * (banks * 16 - len(s['pal']))
        palette_words += list(s['pal']) + [0] * (banks * 16 - len(s['pal']))
        px = bytearray(fw * fh)
        for y in range(box[1], min(box[3], ch)):
            for x in range(box[0], min(box[2], cw)):
                px[(y - box[1]) * fw + x - box[0]] = base + cpx[y * cw + x]
        pics.append(bytes(px))
        side = sidecar(s, cw, ch, box)
        side['palette_base'] = base
        sides.append(side)
        base += banks * 16
    pngio.write_apng_indexed(png_path, fw, fh, pics, palette, [(1, 15)] * len(pics),
                             transparent=range(0, len(palette), 16),
                             high_bits=pngio.pack_high_bits(palette_words))
    return {'frames': sides}


def rebuild_sheet(png_path: str, sheet: dict) -> list:
    """[(palette, tiles, pairs)] per frame from the edited animated PNG."""
    ims = pngio.read_apng_frames(png_path)
    assert len(ims) == len(sheet['frames']), \
        f'{png_path}: {len(ims)} frames, expected {len(sheet["frames"])}'
    return [_rebuild(im, png_path, side, 0, 0, side['palette_base'], im.w, im.h)
            for im, side in zip(ims, sheet['frames'])]


# ---------------------------------------------------------------- face overlays
# A face overlay (shopkeepers; directly follows the body scene) is
# {u8 width, u8 height} in cells, one palette-bank byte per cell, then
# width*height 4bpp tiles in row-major order.  It has no palette of its
# own and draws with the body scene's palette.

def parse_face(off: int, region=None) -> dict:
    region = region or rom.current_region()
    w, h = rom.read_region(region, off, 2)
    n = w * h
    data = rom.read_region(region, off + 2, n + 32 * n)
    return dict(w=w, h=h, banks=list(data[:n]), tiles=data[n:], size=2 + n + 32 * n)


def draw_face(f: dict, px: bytearray, stride: int, x0: int, y0: int) -> None:
    for c in range(f['w'] * f['h']):
        for y in range(8):
            for x in range(8):
                px[(y0 + (c // f['w']) * 8 + y) * stride + x0 + (c % f['w']) * 8 + x] = \
                    f['banks'][c] * 16 + _pixel(f['tiles'][32 * c:32 * c + 32], x, y)


def face_sidecar(f: dict) -> dict:
    # banks of fully transparent cells cannot be read back from the image
    return {'cells': [f['w'], f['h']],
            'blank_cell_banks': {str(c): f['banks'][c] for c in range(f['w'] * f['h'])
                                 if not any(f['tiles'][32 * c:32 * c + 32])}}


def read_face(im, png_path: str, side: dict, x0: int, y0: int) -> bytes:
    """Face overlay bytes (header, banks, tiles) from an image region."""
    w, h = side['cells']
    banks, tiles = [], b''
    for c in range(w * h):
        vals = [im.value(x0 + (c % w) * 8 + x, y0 + (c // w) * 8 + y)[0] for y in range(8) for x in range(8)]
        nib = [v & 15 for v in vals]
        used = {v >> 4 for v in vals if v & 15}
        assert len(used) <= 1, f'{png_path}: face cell {c} mixes palette banks {sorted(used)}'
        banks.append(used.pop() if used else side['blank_cell_banks'][str(c)])
        tiles += bytes(nib[i] | nib[i + 1] << 4 for i in range(0, 64, 2))
    return bytes([w, h] + banks) + tiles


# ---------------------------------------------------------------- shopkeepers
def export_shopkeeper(off: int, png_path: str, region=None) -> dict:
    """One image: the trimmed body scene with the face sheet to its right,
    all in the body's palette.  Returns the sidecar."""
    region = region or rom.current_region()
    s = parse(off, region=region)
    f = parse_face(off + s['size'], region)
    w, h, px = compose(s)
    box = content_box(w, h, px)
    bw, bh = box[2] - box[0], box[3] - box[1]
    fw, fh = f['w'] * 8, f['h'] * 8
    W, H = bw + fw, max(bh, fh)
    out = bytearray(W * H)
    for y in range(bh):
        out[y * W:y * W + bw] = px[(box[1] + y) * w + box[0]:(box[1] + y) * w + box[2]]
    draw_face(f, out, W, bw, 0)
    used = max(out) + 1
    palette = [rgb(c) for c in s['pal']] + [MAGENTA] * max(0, used - len(s['pal']))
    pngio.write_indexed(png_path, W, H, bytes(out), palette, transparent=range(0, len(palette), 16),
                        high_bits=pngio.pack_high_bits(s['pal']))
    side = {'body': sidecar(s, w, h, box), 'face': face_sidecar(f)}
    if bh != H:
        side['body']['height'] = bh
    return side


def rebuild_shopkeeper(png_path: str, side: dict) -> tuple:
    """((palette, tiles, pairs) of the body, face overlay bytes)."""
    im = pngio.Image(png_path)
    fw = side['face']['cells'][0] * 8
    bw, bh = im.w - fw, side['body'].get('height', im.h)
    body = _rebuild(im, png_path, side['body'], 0, 0, 0, bw, bh)
    return body, read_face(im, png_path, side['face'], bw, 0)
