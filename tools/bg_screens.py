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
         pixel, color 0 of each bank transparent), <screen>.json (map
         entries, tiles no map shows, palette bit 15s)
  python3 tools/bg_screens.py format -> tmp/generated/bg/<screen>_*.S, one per
      object, each included at its ROM offset (labels bg_<screen>,
      bg_<screen>_map_<k>, bg_<screen>_pal_<i>, bg_<screen>_palettes)."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, jsonc, ldruns, paths, pngio, rom  # noqa: E402
from gxda.scenes import bgr, rgb  # noqa: E402

REGISTRY = os.path.join(paths.DATA_DIR, 'bg_screens.jsonc')
MAGENTA = (255, 0, 255)


def _int(v):
    return int(v, 16) if isinstance(v, str) else v


def screens() -> dict:
    out = {}
    for name, s in jsonc.load_jsonc(REGISTRY).items():
        if 'tiles_from' in s:
            s = dict(s, tiles=None, tiles_size=0, first_tile=s.get('first_tile', 0),
                     tiles_from=[{k: _int(v) for k, v in b.items()} for b in s['tiles_from']])
        else:
            s = dict(s, tiles=_int(s['tiles']), tiles_size=_int(s['tiles_size']), tiles_from=[])
        for key in ('maps', 'palettes', 'view_palettes'):
            s[key] = [dict(m, at=_int(m['at'])) for m in s.get(key, [])]
        if 'palette_sets' in s:
            s['palette_sets'] = dict(s['palette_sets'], at=_int(s['palette_sets']['at']))
        if 'map_table' in s:
            s['map_table'] = {'at': _int(s['map_table']['at'])}
        out[name] = s
    return out


def _base(s: dict, name: str) -> str:
    return os.path.join(paths.PNG_DIR, s.get('dir', 'ui/bg'), name)


def _png(s: dict, name: str, k: int) -> str:
    if 'name' in s['maps'][k]:
        return _base(s, s['maps'][k]['name']) + '.png'
    return _base(s, name) + (f'_{k}' if len(s['maps']) > 1 else '') + '.png'


def _colors(at: int, n: int) -> list[int]:
    return list(struct.unpack(f'<{n}H', rom.read(at, 2 * n)))


def _palette(s: dict) -> list:
    """256 display colors: owned, view and the first palette-set variant."""
    pal = [MAGENTA] * 256
    sets = [dict(s['palette_sets'], at=s['palette_sets']['at'])] if 'palette_sets' in s else []
    for p in s['view_palettes'] + sets + s['palettes']:
        for i, c in enumerate(_colors(p['at'], p['colors'])):
            pal[16 * p['bank'] + i] = rgb(c)
    return pal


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


def _variant_paths(s: dict, name: str, k: int) -> list:
    """One PNG per palette-set variant (when they do not fit side by side):
    <screen>/<group>/<step>[_<k>].png, groups = palette_sets names."""
    ps = s['palette_sets']
    groups = ps.get('names') or ['']
    n = ps['count'] // len(groups)
    assert n * len(groups) == ps['count'], name
    tail = f'_{k}' if len(s['maps']) > 1 else ''
    return [os.path.join(_base(s, name), g, f'{v % n}{tail}.png') for v in range(ps['count']) for g in [groups[v // n]]]


def _variant(s: dict, v: int) -> list[int]:
    ps = s['palette_sets']
    return _colors(ps['at'] + 2 * ps['colors'] * v, ps['colors'])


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


def export(force: bool) -> None:
    for name, s in screens().items():
        side_path = _base(s, name) + '.json'
        if not force and os.path.exists(side_path):
            continue
        os.makedirs(os.path.dirname(side_path), exist_ok=True)
        tiles = _tiles(s)
        pal, shown, slots, own = _palette(s), set(), _slots(s), _set_banks(s)
        maps = []
        for k, m in enumerate(s['maps']):
            cells = _colors(m['at'], m['width'] * m['rows'])
            maps.append([f'{e:04X}' for e in cells])
            w, h = 8 * m['width'], 8 * m['rows']
            if slots is not None:   # all variants side by side in one PNG
                full, vpal = bytearray(w * len(slots) * h), list(pal)
                for v, banks in enumerate(slots):
                    px = _render(s, m, cells, tiles, lambda b: banks[own.index(b)] if b in own else b, shown)
                    for y in range(h):
                        full[(y * len(slots) + v) * w:(y * len(slots) + v + 1) * w] = px[y * w:(y + 1) * w]
                    if v:
                        for i, c in enumerate(_variant(s, v)):
                            vpal[16 * banks[i // 16] + i % 16] = rgb(c)
                pngio.write_indexed(_png(s, name, k), w * len(slots), h, bytes(full), vpal,
                                    transparent=range(0, 256, 16))
                continue
            px = bytes(_render(s, m, cells, tiles, lambda b: b, shown))
            for v, path in enumerate(_variant_paths(s, name, k)):
                vpal = list(pal)
                for i, c in enumerate(_variant(s, v)):
                    vpal[16 * own[0] + i] = rgb(c)
                os.makedirs(os.path.dirname(path), exist_ok=True)
                pngio.write_indexed(path, w, h, px, vpal, transparent=range(0, 256, 16))
        high = {f"{p['at']:X}": [i for i, c in enumerate(_colors(p['at'], p['colors'])) if c & 0x8000]
                for p in s['palettes'] + _sets(s)}
        with open(side_path, 'w', encoding='utf-8') as f:
            json.dump({'maps': maps, 'hidden_tiles': {} if s['tiles_from'] else
                       {str(t): tiles[t].hex() for t in range(len(tiles)) if t not in shown},
                       'palette_high_bits': high}, f)


def _tiles(s: dict) -> list:
    """Tiles by index (map tile - first_tile): the owned block, or the
    foreign blocks at their VRAM tile numbers (None where nothing is)."""
    if not s.get('tiles_from'):
        block = rom.read(s['tiles'], s['tiles_size'])
        return [block[32 * k:32 * k + 32] for k in range(len(block) // 32)]
    tiles = [None] * 1024
    for b in s['tiles_from']:
        block = rom.read(b['at'], b['size'])
        for k in range(len(block) // 32):
            tiles[b['vram_tile'] + k] = block[32 * k:32 * k + 32]
    return tiles


def _sets(s: dict) -> list:
    """The palette set as one palette entry (for palette_high_bits)."""
    ps = s.get('palette_sets')
    return [{'at': ps['at'], 'colors': ps['colors'] * ps['count']}] if ps else []


def build(name: str, s: dict) -> dict:
    """{label: bytes} for every object of the screen, from its PNGs + sidecar.
    Tiles come from the first copy / variant 0's PNG."""
    with open(_base(s, name) + '.json', encoding='utf-8') as f:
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
        path = _png(s, name, k) if slots is not None else _variant_paths(s, name, k)[0]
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
        high = set(side['palette_high_bits'][f"{p['at']:X}"])
        cols = [bgr(*im0.palette[16 * p['bank'] + c]) | (0x8000 if c in high else 0) for c in range(p['colors'])]
        out[f'bg_{name}_pal_{i}'] = struct.pack(f'<{len(cols)}H', *cols)
    if 'palette_sets' in s:
        ps, cols = s['palette_sets'], []
        pals = ([im0.palette] * ps['count'] if slots is not None else
                [pngio.Image(p).palette for p in _variant_paths(s, name, 0)])
        for v in range(ps['count']):
            banks = slots[v] if slots is not None else own
            cols += [bgr(*pals[v][16 * banks[c // 16] + c % 16]) for c in range(ps['colors'])]
        high = set(side['palette_high_bits'][f"{ps['at']:X}"])
        cols = [c | (0x8000 if i in high else 0) for i, c in enumerate(cols)]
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
    return [(at, f'bg/{label}', label[len(f'bg_{name}_'):] or 'tiles', s.get('run'))
            for name, s in screens().items() for at, label in objects(name, s)]


def fmt() -> None:
    export(False)
    for name, s in screens().items():
        for label, data in build(name, s).items():
            w = asmout.Writer().raw(asmout.header('bg_screens.py')).label(label)
            if isinstance(data, list):   # pointer table
                asmout.write_file(paths.generated(f'bg/{label}.S'), w.words(data).text())
                continue
            rel = f'bg/{label}.bin'
            os.makedirs(paths.generated('bg'), exist_ok=True)
            with open(paths.generated(rel), 'wb') as f:
                f.write(data)
            sized = s.get('sized') and not label.split(f'bg_{name}')[1].startswith(('_pal', '_maps'))
            if sized:
                w.words([len(data)])
            w.raw(f'    .incbin "{rel}"')
            if sized:
                w.balign(16)
            asmout.write_file(paths.generated(f'bg/{label}.S'), w.text())
    ldruns.write('bg_screens')


if __name__ == '__main__':
    if sys.argv[1] == 'export':
        export('--force' in sys.argv)
    else:
        fmt()
