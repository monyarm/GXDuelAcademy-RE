#!/usr/bin/env python3
"""Written-exam screen graphics (file 0x142CA90..0x1430BE0).

Three slot tables (tiles 0x142CA90, BG maps 0x142CAFC, palettes
0x142CB54), then the objects they point at, as the compiler placed them:
4bpp/8bpp tiles, palettes and 32x20 BG maps; BG tiles and maps start with
a u32 byte count; some objects are padded to 16 bytes.  Unused slots point
at the first object.  Sheets (src/data/exam_ui.jsonc) are the runs of
adjacent tile objects, shown with the palette(s) stored right after them.

  python3 tools/exam_ui.py export [--force] -> src/png/exam_ui/<sheet>.png,
                                               layout.json (object order, padding, tables)
  python3 tools/exam_ui.py format           -> tmp/generated/exam_ui.S
A piece with its own palette (one palette per piece) uses colors from
i * palette size on; a sheet without a palette is gray.  The BG maps stay
original.gba bytes."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, jsonc, paths, pngio, region_offsets, rom  # noqa: E402
from gxda.scenes import rgb  # noqa: E402

US_LAYOUT = (0x142CA90, 0x142CAFC, 0x142CB54, 0x1430BE0)
REGION = None
OUT_REGION = None
TILES, MAPS, PALS, END = US_LAYOUT
DIR = os.path.join(paths.PNG_DIR, 'exam_ui')
LAYOUT = os.path.join(DIR, 'layout.json')


def configure(region=None):
    global REGION, OUT_REGION, TILES, MAPS, PALS, END, DIR, LAYOUT
    OUT_REGION = region
    REGION = region or rom.current_region()
    offs = region_offsets.offsets_for(REGION)
    TILES, MAPS, PALS, END = (offs.map_offset(o) for o in US_LAYOUT)
    DIR = os.path.join(paths.PNG_DIR, 'regions', OUT_REGION, 'exam_ui') if OUT_REGION else os.path.join(paths.PNG_DIR, 'exam_ui')
    LAYOUT = os.path.join(DIR, 'layout.json')


def _read(off, size):
    return rom.read_region(REGION, off, size)
REGISTRY = os.path.join(paths.DATA_DIR, 'exam_ui.jsonc')
GRAY = [(17 * i,) * 3 for i in range(16)]


def _w(off: int) -> int:
    return struct.unpack('<I', _read(off, 4))[0]


def _table(start: int, end: int) -> list[int]:
    return [_w(o) - paths.ROM_BASE for o in range(start, end, 4)]


def layout() -> dict:
    """Objects in ROM order (kind, size, header, padding, offset) and the
    three tables as object indices."""
    tables = {'tiles': _table(TILES, MAPS), 'maps': _table(MAPS, PALS), 'palettes': _table(PALS, TILES + 0x130)}
    offs = sorted({o for t in tables.values() for o in t}) + [END]
    kind = {}
    for name in ('palettes', 'maps', 'tiles'):          # tiles win for the shared first object
        for o in tables[name]:
            kind[o] = name
    objs = []
    for off, nxt in zip(offs, offs[1:]):
        gap, w0 = nxt - off, _w(off)
        header = kind[off] != 'palettes' and gap - 20 < w0 <= gap - 4
        size = w0 if header else gap - gap % 32
        objs.append({'kind': kind[off], 'header': header, 'size': size, 'offset': off,
                     'align16': (4 if header else 0) + size != gap})
    index = {o: i for i, o in enumerate(offs[:-1])}
    return {'objects': objs, 'tables': {k: [index[o] for o in v] for k, v in tables.items()}}


def sheets(objs: list, reg: list) -> list[dict]:
    """Registry sheets with their tile and palette object indices."""
    runs, i = [], 0
    while i < len(objs):
        if objs[i]['kind'] != 'tiles':
            i += 1
            continue
        parts = []
        while i < len(objs) and objs[i]['kind'] == 'tiles':
            parts.append(i)
            i += 1
        j, pals = i, []
        while j < len(objs) and objs[j]['kind'] != 'tiles':
            if objs[j]['kind'] == 'palettes':
                pals.append(j)
            j += 1
        runs.append((parts, pals))
    assert len(runs) == len(reg), f'{REGISTRY}: {len(reg)} sheets, ROM has {len(runs)} tile runs'
    out = []
    for (parts, pals), r in zip(runs, reg):
        assert len(parts) == len(r['widths']), f"{r['name']}: {len(parts)} pieces"
        assert len(pals) in (0, 1, len(parts)), f"{r['name']}: {len(pals)} palettes"
        out.append(dict(r, parts=parts, palettes=pals))
    return out


def _png(name: str) -> str:
    return os.path.join(DIR, name + '.png')


def _geometry(objs: list, sh: dict) -> tuple[list, int, int]:
    """([x, y] per piece in tiles, sheet width, sheet height in tiles):
    the registry's "at", or the pieces side by side."""
    sizes = [(w, objs[o]['size'] // (8 * sh.get('bpp', 4)) // w) for o, w in zip(sh['parts'], sh['widths'])]
    at = sh.get('at') or [[sum(w for w, _ in sizes[:k]), 0] for k in range(len(sizes))]
    return at, max(x + w for (x, _), (w, _) in zip(at, sizes)), max(y + h for (_, y), (_, h) in zip(at, sizes))


def _palette_base(sh: dict, objs: list, k: int) -> int:
    """First PNG color of piece k (its own palette when there is one each)."""
    if len(sh['palettes']) < 2:
        return 0
    return sum(objs[p]['size'] // 2 for p in sh['palettes'][:k])


def export(force: bool) -> None:
    if os.path.exists(LAYOUT) and not force:
        return
    os.makedirs(DIR, exist_ok=True)
    lay = layout()
    objs = lay['objects']
    for sh in sheets(objs, jsonc.load_jsonc(REGISTRY)):
        bpp = sh.get('bpp', 4)
        pal = []
        for p in sh['palettes']:
            pal += struct.unpack(f"<{objs[p]['size'] // 2}H", _read(objs[p]['offset'], objs[p]['size']))
        xs, wt, ht = _geometry(objs, sh)
        px = bytearray(64 * wt * ht)
        for k, (o, w) in enumerate(zip(sh['parts'], sh['widths'])):
            data = _read(objs[o]['offset'] + 4 * objs[o]['header'], objs[o]['size'])
            base, ts = _palette_base(sh, objs, k), 8 * bpp
            assert len(data) % (ts * w) == 0, f"{sh['name']}: piece {k} is not {w} tiles wide"
            for t in range(len(data) // ts):
                tile = data[t * ts:(t + 1) * ts]
                for i in range(64):
                    v = tile[i] if bpp == 8 else tile[i // 2] >> 4 * (i & 1) & 15
                    px[((xs[k][1] + t // w) * 8 + i // 8) * 8 * wt + (xs[k][0] + t % w) * 8 + i % 8] = base + v
        pal_rgb = [rgb(c) for c in pal] or GRAY
        pngio.write_indexed(_png(sh['name']), 8 * wt, 8 * ht, bytes(px), pal_rgb,   # 4bpp: color 0 of
                            transparent=range(0, len(pal_rgb), 16) if bpp == 4 else (),  # each bank
                            high_bits=pngio.pack_high_bits(pal))
    with open(LAYOUT, 'w', encoding='utf-8') as f:
        json.dump(lay, f, indent=1)


def _sheet_data(sh: dict, objs: list) -> tuple[list, list]:
    """(piece bytes, palette words per palette object) from the PNG."""
    im = pngio.Image(_png(sh['name']))
    assert im.ctype == 3, _png(sh['name'])
    bpp = sh.get('bpp', 4)
    xs, wt, _ = _geometry(objs, sh)
    assert (im.w, im.h) == (8 * wt, 8 * _geometry(objs, sh)[2]), f"{_png(sh['name'])}: size must stay"
    pieces = []
    for k, (o, w) in enumerate(zip(sh['parts'], sh['widths'])):
        base, out = _palette_base(sh, objs, k), bytearray()
        for t in range(objs[o]['size'] // (8 * bpp)):
            vals = [im.value((xs[k][0] + t % w) * 8 + i % 8, (xs[k][1] + t // w) * 8 + i // 8)[0] - base
                    for i in range(64)]
            assert min(vals) >= 0 and max(vals) < (256 if bpp == 8 else 16), \
                f"{_png(sh['name'])}: piece {k} uses colors outside its palette"
            out += bytes(vals) if bpp == 8 else bytes(vals[i] | vals[i + 1] << 4 for i in range(0, 64, 2))
        pieces.append(bytes(out))
    colors = [im.palette_word(i) for i in range(len(im.palette))]
    pals, at = [], 0
    for p in sh['palettes']:
        n = objs[p]['size'] // 2
        pals.append(colors[at:at + n])
        at += n
    return pieces, pals


def fmt() -> None:
    export(False)
    with open(LAYOUT, encoding='utf-8') as f:
        lay = json.load(f)
    objs = lay['objects']
    label, data = {}, {}
    for sh in sheets(objs, jsonc.load_jsonc(REGISTRY)):
        pieces, pals = _sheet_data(sh, objs)
        for k, (o, b) in enumerate(zip(sh['parts'], pieces)):
            label[o], data[o] = f"exam_ui_{sh['name']}_{k}", b
        for k, (p, c) in enumerate(zip(sh['palettes'], pals)):
            label[p], data[p] = f"exam_ui_{sh['name']}_pal_{k}", struct.pack(f'<{len(c)}H', *c)
    w = cdata.CData()
    for name in ('tiles', 'maps', 'palettes'):
        labels = [label.get(i, f'exam_ui_map_{i}') for i in lay['tables'][name]]
        w.label(f'exam_ui_{name}_table').expr_words(
            [f'(u32){x}' for x in labels], labels)
    for i, o in enumerate(objs):
        if o['kind'] == 'maps':
            label[i], data[i] = f'exam_ui_map_{i}', _read(o['offset'] + 4, o['size'])
        assert len(data[i]) == o['size'], (label[i], len(data[i]), o['size'])
        w.label(label[i])
        if o['header']:
            w.words32([o['size']])
        w.bytes(data[i])
        if o['align16']:
            w.balign(16)
    asmout.write_file(paths.generated(os.path.join('regions', OUT_REGION, 'c_src/exam_ui.c') if OUT_REGION else 'c_src/exam_ui.c'),
                      w.render('exam_ui.py'))


if __name__ == '__main__':
    a = sys.argv[1:]
    reg = a[a.index('--region') + 1] if '--region' in a else None
    configure(reg)
    if 'export' in sys.argv:
        export('--force' in sys.argv)
    else:
        fmt()
