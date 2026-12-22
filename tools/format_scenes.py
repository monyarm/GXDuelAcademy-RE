#!/usr/bin/env python3
"""Generate tmp/generated/<dir>/<name>.S for each scene include of
src/linker.ld or a data source, plus scenes/<table>.S / <table>_table.S for each scene root
table in src/data/scene_tables.jsonc, rebuilt from the composed PNGs + JSON
sidecars in src/png/<dir> (tools/gxda/scenes.py).  the layout places each file at the
scene's (or animation table's) original offset.
"""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import asmout, cdata, jsonc, paths, rom, scenes  # noqa: E402

BIN_DIR = os.path.join(paths.ROOT, 'tmp', 'gfx')


def words(vals, per=8):
    return [f'    .hword {", ".join(f"0x{v:04X}" for v in vals[i:i + per])}'
            for i in range(0, len(vals), per)]


def frame_cdata(label: str, stem: str, built, bpp: int = 4, bin_root: str = None):
    """CData for one frame and (re)write its derived palette/tile bins."""
    pal, tiles, pairs = built
    ext = f'.{bpp}bpp'
    base = os.path.join(bin_root or BIN_DIR, stem)
    os.makedirs(os.path.dirname(base), exist_ok=True)
    with open(base + ext, 'wb') as f:
        f.write(tiles)
    with open(base + '.gbapal', 'wb') as f:
        f.write(struct.pack(f'<{len(pal)}H', *pal))
    n_pal, n_tiles, n_pairs = len(pal), len(tiles) // (8 * bpp), len(pairs)
    pal_bytes = struct.pack(f'<{len(pal)}H', *pal)
    cd = cdata.CData().label(label)
    cd.hwords16([n_pal] * 4).bytes(pal_bytes)
    cd.hwords16([n_tiles] * 4).bytes(tiles)
    cd.hwords16([n_pairs] * 4).hwords16([v for p in pairs for v in p])
    return cd


def entry_cdata(e: dict, png_root: str = None, bin_root: str = None):
    label = e['label']
    png_root = png_root or paths.PNG_DIR
    base = os.path.join(png_root, e['stem'])
    if not os.path.exists(base + '.png'):
        base = os.path.join(paths.PNG_DIR, e['stem'])
    side = json.load(open(base + '.json'))
    if e['table'] is None:
        return frame_cdata(label, e['stem'], scenes.rebuild(base + '.png', side), e['bpp'], bin_root)
    built = scenes.rebuild_sheet(base + '.png', side)
    labels = [f'{label}_f{k:02d}' for k in range(len(built))]
    cd = cdata.CData().label(label).expr_words(
        [f'(u32){x}' for x in labels], labels)
    for k, b in enumerate(built):
        cd.append(frame_cdata(f'{label}_f{k:02d}', f'{e["stem"]}_f{k:02d}', b, e['bpp'], bin_root))
    return cd


def write_c(path: str, cd) -> None:
    text = cd.render('format_scenes.py')
    os.makedirs(os.path.dirname(path), exist_ok=True)
    if not os.path.exists(path) or open(path).read() != text:
        with open(path, 'w') as f:
            f.write(text)


def main() -> int:
    args = sys.argv[1:]
    region_arg = args[args.index('--region') + 1] if '--region' in args else None
    region = region_arg or rom.current_region()
    png_root = os.path.join(paths.PNG_DIR, 'regions', region_arg) if region_arg else paths.PNG_DIR
    bin_root = os.path.join(paths.ROOT, 'tmp', 'gfx', 'regions', region_arg) if region_arg else BIN_DIR
    gen_root = os.path.join(paths.GENERATED_DIR, 'regions', region_arg) if region_arg else paths.GENERATED_DIR
    declared = scenes.declared_entries(region)
    if region_arg:
        declared = [e for e in declared if os.path.exists(os.path.join(png_root, e['stem'] + '.png'))]
    for e in declared:
        write_c(os.path.join(gen_root, f'c_src/{e["stem"]}.c'), entry_cdata(e, png_root, bin_root))
    # Root tables: the entries (contiguous in ROM, emitted in ROM order)
    # and the pointer table that lists them (in table order).
    tables = scenes.tables(region)
    table_conf = jsonc.load_jsonc(scenes.TABLES_JSON)
    for name, (_, es) in tables.items():
        if region_arg and not any(os.path.exists(os.path.join(png_root, e['stem'] + '.png')) for e in es):
            continue
        cd = cdata.CData()
        for e in sorted(es, key=lambda e: e['frames'][0] if e['table'] is None else e['table']):
            cd.append(entry_cdata(e, png_root, bin_root))
        write_c(os.path.join(gen_root, f'c_src/scenes/{name}.c'), cd)
        if region_arg:      # the pointer table has the same source in every region
            continue
        td = cdata.CData()
        for alias in table_conf.get(name, {}).get('aliases', []):
            td.label(alias)
        td.label(f'{name}_table')
        labels = [e['label'] for e in es]
        td.expr_words([f'(u32){x}' for x in labels], labels)
        write_c(os.path.join(gen_root, f'c_src/scenes/{name}_table.c'), td)
    print(f'Generated {len(declared)} scene sources + {len(tables)} scene tables')
    return 0


if __name__ == '__main__':
    sys.exit(main())
