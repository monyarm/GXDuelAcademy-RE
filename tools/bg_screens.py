#!/usr/bin/env python3
"""Background screens listed in src/data/bg_screens.jsonc: a 4bpp tile block
drawn through one or more screen maps (F_080DC76C-style: u16 entries,
tile bits 0-9 where 0 = empty, flips 10-11, palette bank 12-15).

Per screen (file offsets in the registry):
  tiles, tiles_size   the tile block; map tile t draws block tile
                      t - first_tile (t = 0 draws nothing)
  maps                [{at, width, rows, bank_offset, name}] (bank_offset is
                      added to each entry's bank when drawn; name = PNG name
                      instead of <screen>_<k>, zero_is_blank: false when
                      the map is copied by a code loop that also draws
                      tile 0)
  map_table           {at}: a pointer table naming the maps in order
  tiles_from          [{at, size, vram_tile}] instead of tiles / tiles_size:
                      the maps draw tile blocks owned elsewhere (file offset,
                      byte size, VRAM tile number of its first tile); the
                      screen owns only its maps (and palettes), its PNGs are
                      previews and the maps are edited in the sidecar
  first_tile (per map) overrides the screen's for that map
  sized               the tile block and the maps carry a u32 byte count
                      before them (the label marks it; "tiles"/"at" stay the
                      data offsets) and are padded to 16 bytes after
  palettes            [{at, colors, bank}]: owned palettes, rebuilt from the
                      PNGs' palette at that bank
  view_palettes       [{at, colors, bank}]: palettes owned elsewhere, only for
                      display
  palette_sets        {at, colors, count, bank, names}: variants of one
                      palette.  The screen is drawn once per variant: side
                      by side in one PNG when the extra variants fit in
                      banks no palette uses (variant v in its own banks),
                      else one PNG per variant in <screen>/<name>/<step>.png
                      (the variants split evenly between the names)

  python3 tools/bg_screens.py export [--force]
      -> src/png/<dir>/<screen>[_<k>].png (one per map; index = bank * 16 +
         pixel, color 0 of each bank transparent; palette bit 15 in the
         PNG's gXPh chunk), <screen>.json (map entries, tiles no map shows)
  python3 tools/bg_screens.py format -> tmp/generated/bg/<screen>_*.S, one per
      object, each included at its ROM offset (labels bg_<screen>,
      bg_<screen>_map_<k>, bg_<screen>_pal_<i>, bg_<screen>_palettes)."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, jsonc, ldruns, paths, pngio, region_offsets, rom  # noqa: E402
from gxda.scenes import rgb  # noqa: E402

REGISTRY = os.path.join(paths.DATA_DIR, 'bg_screens.jsonc')
MAGENTA = (255, 0, 255)


def _int(v):
    return int(v, 16) if isinstance(v, str) else v


def screens(region=None) -> dict:
    region = region or rom.current_region()
    out = {}
    offs = region_offsets.offsets_for(region)
    for name, base in jsonc.load_jsonc(REGISTRY).items():
        if 'tiles_from' in base:
            s = dict(base, tiles=None, tiles_size=0, first_tile=base.get('first_tile', 0),
                     tiles_from=[{k: _int(v) for k, v in b.items()} for b in base['tiles_from']])
        else:
            s = dict(base, tiles=_int(base['tiles']), tiles_size=_int(base['tiles_size']), tiles_from=[])
        for key in ('maps', 'palettes', 'view_palettes'):
            s[key] = [dict(m, at=_int(m['at'])) for m in base.get(key, [])]
        if 'palette_sets' in s:
            s['palette_sets'] = dict(s['palette_sets'], at=_int(s['palette_sets']['at']))
        if 'map_table' in s:
            s['map_table'] = {'at': _int(s['map_table']['at'])}
        if region and not offs.identity:
            if s['tiles_from']:
                s['tiles_from'] = [dict(b, at=offs.map_offset(b['at']),
                                        size=offs.object_size(b['at'], b['size'])) for b in s['tiles_from']]
            else:
                us_tiles, us_size = s['tiles'], s['tiles_size']
                s['tiles'] = offs.map_offset(us_tiles)
                # tile blocks are whole 32-byte tiles; object_size can include the
                # alignment gap before the following object
                s['tiles_size'] = offs.object_size(us_tiles, us_size) // 32 * 32
            for m in s['maps']:
                m['at'] = offs.map_offset(m['at'])
            for m in s['palettes'] + s['view_palettes']:
                m['at'] = offs.map_offset(m['at'])
            if 'palette_sets' in s:
                s['palette_sets']['at'] = offs.map_offset(s['palette_sets']['at'])
            if 'map_table' in s:
                s['map_table']['at'] = offs.map_offset(s['map_table']['at'])
        out[name] = s
    return out

def _base(s: dict, name: str, region=None) -> str:
    root = os.path.join(paths.PNG_DIR, 'regions', region) if region else paths.PNG_DIR
    return os.path.join(root, s.get('dir', 'ui/bg'), name)


def _png(s: dict, name: str, k: int, region=None) -> str:
    if 'name' in s['maps'][k]:
        return _base(s, s['maps'][k]['name'], region) + '.png'
    return _base(s, name, region) + (f'_{k}' if len(s['maps']) > 1 else '') + '.png'


def _read(region, off: int, size: int) -> bytes:
    region = region or rom.current_region()
    return rom.read_region(region, off, size)


def _colors(at: int, n: int, region=None) -> list[int]:
    return list(struct.unpack(f'<{n}H', _read(region, at, 2 * n)))


def _palette(s: dict, region=None) -> tuple[list, list]:
    """256 display colors and full GBA words: owned, view and the first
    palette-set variant."""
    pal, words = [MAGENTA] * 256, [0] * 256
    sets = [dict(s['palette_sets'], at=s['palette_sets']['at'])] if 'palette_sets' in s else []
    for p in s['view_palettes'] + sets + s['palettes']:
        for i, c in enumerate(_colors(p['at'], p['colors'], region)):
            pal[16 * p['bank'] + i] = rgb(c)
            words[16 * p['bank'] + i] = c
    return pal, words


def _cell(tile: bytes, e: int, x: int, y: int) -> int:
    sx, sy = (7 - x if e >> 10 & 1 else x), (7 - y if e >> 11 & 1 else y)
    return tile[(sy * 8 + sx) // 2] >> 4 * (sx & 1) & 15


def _set_banks(s: dict) -> list:
    ps = s.get('palette_sets')
    return list(range(ps['bank'], ps['bank'] + -(-ps['colors'] // 16))) if ps else []


def _slots(s: dict) -> list | None:
    """Banks each palette-set variant is drawn with when all variants fit in
    one PNG side by side (variant 0 in the set's own banks, the others in
    banks no palette uses); None when they do not fit (one PNG each)."""
    ps, own = s.get('palette_sets'), _set_banks(s)
    if not ps:
        return [own]
    used = set(own) | {p['bank'] + j for p in s['palettes'] + s['view_palettes'] for j in range(-(-p['colors'] // 16))}
    free = [b for b in range(16) if b not in used]
    if (ps['count'] - 1) * len(own) > len(free):
        return None
    return [own] + [free[(v - 1) * len(own):v * len(own)] for v in range(1, ps['count'])]


def _variant_paths(s: dict, name: str, k: int, region=None) -> list:
    """One PNG per palette-set variant (when they do not fit side by side):
    <screen>/<group>/<step>[_<k>].png, groups = palette_sets names."""
    ps = s['palette_sets']
    groups = ps.get('names') or ['']
    n = ps['count'] // len(groups)
    assert n * len(groups) == ps['count'], name
    tail = f'_{k}' if len(s['maps']) > 1 else ''
    return [os.path.join(_base(s, name, region), g, f'{v % n}{tail}.png') for v in range(ps['count']) for g in [groups[v // n]]]


def _variant(s: dict, v: int, region=None) -> list[int]:
    ps = s['palette_sets']
    return _colors(ps['at'] + 2 * ps['colors'] * v, ps['colors'], region)


def _render(s: dict, m: dict, cells: list, tiles: list, remap, shown: set) -> bytearray:
    w = 8 * m['width']
    px = bytearray(w * 8 * m['rows'])
    for i, e in enumerate(cells):
        t = (e & 0x3FF) - m.get('first_tile', s['first_tile'])
        if (m.get('zero_is_blank', True) and not e & 0x3FF) or not 0 <= t < len(tiles) or tiles[t] is None:
            continue
        shown.add(t)
        bank = remap((e >> 12) + m.get('bank_offset', 0) & 15)
        for p in range(64):
            px[((i // m['width']) * 8 + p // 8) * w + (i % m['width']) * 8 + p % 8] = bank * 16 + _cell(tiles[t], e, p % 8, p // 8)
    return px


def _screen_differs(name: str, s: dict, region: str) -> bool:
    base = rom.base_region()
    us = screens(base)[name]
    if s.get('tiles_from'):
        for bs, bu in zip(s['tiles_from'], us['tiles_from']):
            if bs['size'] != bu['size'] or _read(region, bs['at'], bs['size']) != _read(base, bu['at'], bu['size']):
                return True
    elif 'tiles' in s:
        if s['tiles_size'] != us['tiles_size'] or \
                _read(region, s['tiles'], s['tiles_size']) != _read(base, us['tiles'], us['tiles_size']):
            return True
    for ms, mu in zip(s['maps'], us['maps']):
        if (ms['width'], ms['rows'], ms.get('first_tile'), ms.get('bank_offset'), ms.get('zero_is_blank')) != \
           (mu['width'], mu['rows'], mu.get('first_tile'), mu.get('bank_offset'), mu.get('zero_is_blank')):
            return True
        n = ms['width'] * ms['rows']
        if _colors(ms['at'], n, region) != _colors(mu['at'], n, base):
            return True
    for key in ('palettes', 'view_palettes'):
        for ps, pu in zip(s.get(key, []), us.get(key, [])):
            if (ps['colors'], ps['bank']) != (pu['colors'], pu['bank']) or \
                    _colors(ps['at'], ps['colors'], region) != _colors(pu['at'], pu['colors'], base):
                return True
    if 'palette_sets' in s:
        ps, pu = s['palette_sets'], us['palette_sets']
        if (ps['colors'], ps['count'], ps['bank']) != (pu['colors'], pu['count'], pu['bank']) or \
                _colors(ps['at'], ps['colors'] * ps['count'], region) != _colors(pu['at'], pu['colors'] * pu['count'], base):
            return True
    return False


def export(force: bool, region=None) -> None:
    out_region = region
    region = region or rom.current_region()
    cfg_screens = screens(region)
    base = rom.base_region()
    for name, s in cfg_screens.items():
        if out_region and region != base and not _screen_differs(name, s, region):
            continue
        side_path = _base(s, name, out_region) + '.json'
        if not force and os.path.exists(side_path):
            continue
        os.makedirs(os.path.dirname(side_path), exist_ok=True)
        tiles = _tiles(s, region)
        (pal, pal_words), shown, slots, own = _palette(s, region), set(), _slots(s), _set_banks(s)
        maps = []
        for k, m in enumerate(s['maps']):
            cells = _colors(m['at'], m['width'] * m['rows'], region)
            maps.append([f'{e:04X}' for e in cells])
            w, h = 8 * m['width'], 8 * m['rows']
            if slots is not None:   # all variants side by side in one PNG
                full, vpal, vwords = bytearray(w * len(slots) * h), list(pal), list(pal_words)
                for v, banks in enumerate(slots):
                    px = _render(s, m, cells, tiles, lambda b: banks[own.index(b)] if b in own else b, shown)
                    for y in range(h):
                        full[(y * len(slots) + v) * w:(y * len(slots) + v + 1) * w] = px[y * w:(y + 1) * w]
                    if v:
                        for i, c in enumerate(_variant(s, v, region)):
                            idx = 16 * banks[i // 16] + i % 16
                            vpal[idx] = rgb(c)
                            vwords[idx] = c
                pngio.write_indexed(_png(s, name, k, out_region), w * len(slots), h, bytes(full), vpal,
                                    transparent=range(0, 256, 16),
                                    high_bits=pngio.pack_high_bits(vwords))
                continue
            px = bytes(_render(s, m, cells, tiles, lambda b: b, shown))
            for v, path in enumerate(_variant_paths(s, name, k, out_region)):
                vpal, vwords = list(pal), list(pal_words)
                for i, c in enumerate(_variant(s, v, region)):
                    idx = 16 * own[0] + i
                    vpal[idx] = rgb(c)
                    vwords[idx] = c
                os.makedirs(os.path.dirname(path), exist_ok=True)
                pngio.write_indexed(path, w, h, px, vpal, transparent=range(0, 256, 16),
                                    high_bits=pngio.pack_high_bits(vwords))
        with open(side_path, 'w', encoding='utf-8') as f:
            json.dump({'maps': maps, 'hidden_tiles': {} if s['tiles_from'] else
                       {str(t): tiles[t].hex() for t in range(len(tiles)) if t not in shown}}, f)


def _tiles(s: dict, region=None) -> list:
    """Tiles by index (map tile - first_tile): the owned block, or the
    foreign blocks at their VRAM tile numbers (None where nothing is)."""
    if not s.get('tiles_from'):
        block = _read(region, s['tiles'], s['tiles_size'])
        return [block[32 * k:32 * k + 32] for k in range(len(block) // 32)]
    tiles = [None] * 1024
    for b in s['tiles_from']:
        block = _read(region, b['at'], b['size'])
        for k in range(len(block) // 32):
            tiles[b['vram_tile'] + k] = block[32 * k:32 * k + 32]
    return tiles


def build(name: str, s: dict, region=None, out_region=None) -> dict:
    """{label: bytes} for every object of the screen, from its PNGs + sidecar.
    Tiles come from the first copy / variant 0's PNG."""
    with open(_base(s, name, out_region) + '.json', encoding='utf-8') as f:
        side = json.load(f)
    n = s['tiles_size'] // 32
    tiles = [bytes.fromhex(side['hidden_tiles'][str(t)]) if str(t) in side['hidden_tiles'] else None
             for t in range(n)]
    slots, own = _slots(s), _set_banks(s)
    out, im0 = {}, None
    for k, m in enumerate(s['maps']):
        cells = [int(e, 16) for e in side['maps'][k]]
        out[f'bg_{name}_map_{k}'] = struct.pack(f'<{len(cells)}H', *cells)
        if s['tiles_from']:     # foreign tiles: the PNG is a preview
            assert not s['palettes'] and 'palette_sets' not in s, f'{name}: owned palettes need owned tiles'
            continue
        path = _png(s, name, k, out_region) if slots is not None else _variant_paths(s, name, k, out_region)[0]
        im = pngio.Image(path)
        copies = len(slots) if slots is not None else 1
        assert im.ctype == 3 and (im.w, im.h) == (8 * m['width'] * copies, 8 * m['rows']), path
        im0 = im0 or im
        for i, e in enumerate(cells):
            t = (e & 0x3FF) - s['first_tile']
            if (m.get('zero_is_blank', True) and not e & 0x3FF) or not 0 <= t < n or tiles[t] is not None:
                continue
            bank = (e >> 12) + m.get('bank_offset', 0) & 15
            nib = [0] * 64
            for p in range(64):
                x, y = p % 8, p // 8
                v = im.value((i % m['width']) * 8 + x, (i // m['width']) * 8 + y)[0]
                assert v >> 4 == bank, f'{path}: cell {i} uses colors outside bank {bank}'
                nib[(7 - y if e >> 11 & 1 else y) * 8 + (7 - x if e >> 10 & 1 else x)] = v & 15
            tiles[t] = bytes(nib[j] | nib[j + 1] << 4 for j in range(0, 64, 2))
    if not s['tiles_from']:
        assert all(t is not None for t in tiles), f'{name}: tiles missing'
        out[f'bg_{name}'] = b''.join(tiles)
    for i, p in enumerate(s['palettes']):
        cols = [im0.palette_word(16 * p['bank'] + c) for c in range(p['colors'])]
        out[f'bg_{name}_pal_{i}'] = struct.pack(f'<{len(cols)}H', *cols)
    if 'palette_sets' in s:
        ps, cols = s['palette_sets'], []
        pals = ([im0] * ps['count'] if slots is not None else
                [pngio.Image(p) for p in _variant_paths(s, name, 0, out_region)])
        for v in range(ps['count']):
            banks = slots[v] if slots is not None else own
            cols += [pals[v].palette_word(16 * banks[c // 16] + c % 16) for c in range(ps['colors'])]
        out[f'bg_{name}_palettes'] = struct.pack(f'<{len(cols)}H', *cols)
    if 'map_table' in s:
        out[f'bg_{name}_maps'] = [f'bg_{name}_map_{k}' for k in range(len(s['maps']))]
    return out


def objects(name: str, s: dict) -> list[tuple[int, str]]:
    """(file offset, label) of every object, for placing the includes."""
    objs = [] if s['tiles_from'] else [(s['tiles'], f'bg_{name}')]
    objs += [(m['at'], f'bg_{name}_map_{k}') for k, m in enumerate(s['maps'])]
    objs += [(p['at'], f'bg_{name}_pal_{i}') for i, p in enumerate(s['palettes'])]
    if 'palette_sets' in s:
        objs.append((s['palette_sets']['at'], f'bg_{name}_palettes'))
    if 'map_table' in s:
        objs.append((s['map_table']['at'], f'bg_{name}_maps'))
    return objs


def ld_objects() -> list:
    """[(file offset, object, part, run spec)] for gxda.ldruns; parts "tiles", "map_<k>",
    "pal_<i>", "palettes" (palette sets) and "maps" (map table)."""
    return [(at, f'c/bg/{label}', label[len(f'bg_{name}_'):] or 'tiles', s.get('run'))
            for name, s in screens().items() for at, label in objects(name, s)]


def fmt(region=None) -> None:
    out_region = region
    src_region = region or rom.current_region()
    if not out_region:
        export(False, None)
    out_dir = os.path.join('regions', out_region, 'c_src') if out_region else 'c_src'
    for name, s in screens(src_region).items():
        if out_region and src_region != rom.base_region() and not os.path.exists(_base(s, name, out_region) + '.json'):
            continue
        for label, data in build(name, s, src_region, out_region).items():
            cd = cdata.CData().label(label)
            if isinstance(data, list):   # pointer table
                cd.expr_words([f'(u32){x}' for x in data], data)
            else:
                sized = s.get('sized') and not label.split(f'bg_{name}')[1].startswith(('_pal', '_maps'))
                if sized:
                    cd.words32([len(data)])
                cd.bytes(data)
                if sized:
                    cd.balign(16)
            asmout.write_file(paths.generated(f'{out_dir}/bg/{label}.c'),
                              cd.render('bg_screens.py'))
    if not out_region:
        ldruns.write('bg_screens')


if __name__ == '__main__':
    a = sys.argv[1:]
    reg = a[a.index('--region') + 1] if '--region' in a else None
    if 'export' in sys.argv:
        export('--force' in sys.argv, reg)
    else:
        fmt(reg)
