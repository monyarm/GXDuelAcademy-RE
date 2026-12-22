#!/usr/bin/env python3
"""Extract region-specific card artwork/thumbnails that differ from the US ROM.

Compares every card art slot and thumbnail slot of a region ROM against the US
reference ROM using the card art layout in tools/export_card_art.py.  Slots
whose palette or bitmap bytes differ are rendered as PNGs under
src/png/regions/<region>/<subdir>/<stem>.png (gitignored, ROM-derived) and
converted with tools/pngtobin into tmp/gfx/regions/<region>/<subdir>/ so the
region build can put that directory first on the assembler include path.

The region's card-art base offsets are derived from the US layout through
gxda.region_offsets (US/EU are identical; JP shifts are derived from the target
ROM's object layout).
"""

import argparse
import json
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cards as cards_db, paths, region_offsets  # noqa: E402
from export_card_art import BINTOPNG, NUM_CARDS, SETS  # noqa: E402
from format_cards import write_card_art  # noqa: E402

PNGTOBIN = os.path.join(paths.ROOT, 'tools', 'pngtobin')


def read_at(rom_path: str, offset: int, size: int) -> bytes:
    with open(rom_path, 'rb') as f:
        f.seek(offset)
        data = f.read(size)
    if len(data) != size:
        raise ValueError(f'{rom_path}: short read at 0x{offset:X}: {len(data)} != {size}')
    return data


def base_region_name(args) -> str:
    import os as _os
    if _os.path.abspath(args.us_rom) == _os.path.abspath(args.rom):
        return args.region
    from gxda import rom as _rom
    return _rom.base_region()


def render(rom_path: str, index: int, name: str, out_dir: str, subdir: str, bases=None) -> None:
    pal_base, bmp_base, pal_size, bmp_size, width = SETS[subdir]
    if bases:
        pal_base, bmp_base = bases
    pal = read_at(rom_path, pal_base + index * pal_size, pal_size)
    bmp = read_at(rom_path, bmp_base + index * bmp_size, bmp_size)
    bin_path = os.path.join(out_dir, f'{name}.bin')
    pal_path = os.path.join(out_dir, f'{name}.gbapal')
    with open(bin_path, 'wb') as f:
        f.write(bmp)
    with open(pal_path, 'wb') as f:
        f.write(pal)
    subprocess.run([BINTOPNG, bin_path, str(width), '8'], cwd=paths.ROOT, check=True)
    os.unlink(bin_path)
    os.unlink(pal_path)


def convert_pngs(region: str) -> None:
    for subdir, (_, _, pal_size, _, _) in SETS.items():
        png_dir = os.path.join(paths.ROOT, 'src', 'png', 'regions', region, subdir)
        gfx_dir = os.path.join(paths.ROOT, 'tmp', 'gfx', 'regions', region, subdir)
        if not os.path.isdir(png_dir):
            continue
        os.makedirs(gfx_dir, exist_ok=True)
        for fname in sorted(os.listdir(png_dir)):
            if not fname.endswith('.png'):
                continue
            png = os.path.join(png_dir, fname)
            stem = fname[:-4]
            subprocess.run([
                PNGTOBIN, png, '8', str(pal_size // 2),
                os.path.join(gfx_dir, stem),
            ], cwd=paths.ROOT, check=True)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--region', required=True)
    parser.add_argument('--rom', required=True)
    parser.add_argument('--us-rom', default=os.path.join(paths.ROOT, 'roms', 'us.gba'))
    parser.add_argument('--force', action='store_true')
    args = parser.parse_args()

    if args.region == 'us':
        print('no region asset extraction needed for us', file=sys.stderr)
        return 0
    if not os.path.exists(args.rom):
        print(f'region ROM not found: {args.rom}', file=sys.stderr)
        return 2
    if not os.path.exists(args.us_rom):
        print(f'US ROM not found: {args.us_rom}', file=sys.stderr)
        return 2

    with open(paths.CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    names = cards_db.art_file_stems(cards)
    if args.region == base_region_name(args):
        print(f'{args.region}: 0 differing card art PNGs -> src/png/regions/{args.region}/')
        return 0
    offs = region_offsets.offsets_for(args.region)
    changed = []
    for subdir, (pal_base, bmp_base, pal_size, bmp_size, _) in SETS.items():
        bases = (offs.map_offset(pal_base), offs.map_offset(bmp_base))
        rg_pal_base, rg_bmp_base = bases
        out_dir = os.path.join(paths.ROOT, 'src', 'png', 'regions', args.region, subdir)
        for index, name in enumerate(names):
            pal_off = pal_base + index * pal_size
            bmp_off = bmp_base + index * bmp_size
            us_pal = read_at(args.us_rom, pal_off, pal_size)
            us_bmp = read_at(args.us_rom, bmp_off, bmp_size)
            rg_pal = read_at(args.rom, rg_pal_base + index * pal_size, pal_size)
            rg_bmp = read_at(args.rom, rg_bmp_base + index * bmp_size, bmp_size)
            if us_pal == rg_pal and us_bmp == rg_bmp:
                continue
            os.makedirs(out_dir, exist_ok=True)
            png = os.path.join(out_dir, f'{name}.png')
            if args.force or not os.path.exists(png):
                render(args.rom, index, name, out_dir, subdir, bases)
            changed.append(f'{subdir}/{name}.png')

    convert_pngs(args.region)
    for subdir in {item.split('/')[0] for item in changed}:
        stem = {'cards': 'card', 'card_thumbs': 'card_thumb'}[subdir]
        out = [paths.generated(f'regions/{args.region}/{stem}_{k}.bin') for k in ('palettes', 'bitmaps')]
        os.makedirs(os.path.dirname(out[0]), exist_ok=True)
        write_card_art(cards, f'{stem}_palettes', out[0], f'{stem}_bitmaps', out[1], subdir, args.region)
    print(f'{args.region}: {len(changed)} differing card art PNGs -> '
          f'src/png/regions/{args.region}/')
    for item in changed:
        print('  ' + item)
    return 0


if __name__ == '__main__':
    sys.exit(main())
