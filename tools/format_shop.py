#!/usr/bin/env encoding=utf-8
"""
Generates tmp/generated/shop_strings.S from src/data/shop/*.json.

Converts strings to Shift-JIS bytes and emits them sequentially as explicit bytes.
"""

import json
import os
import sys

from gxda import asmout, cdata, paths, shop as shop_db
from gxda.slug import unique_slugs
from gxda import textcodec
from gxda.textcodec import encode as sjis_encode

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GENERATED_DIR = paths.GENERATED_DIR
STRINGS_OUT   = paths.generated('c_src/shop_strings.c')
PACK_DATA_OUT = paths.generated('c_src/pack_data.c')
PACK_ART_OUT = paths.generated('c_src/pack_art.c')
PACK_ART_SMALL_OUT = paths.generated('c_src/pack_art_small.c')
OFFSETS_OUT = paths.generated('c_src/shop_string_offsets.c')   # file 0x17F2B44


def _make_slugs(packs: list) -> list:
    return unique_slugs([p['name'] for p in packs], prefix='shop_pack',
                        strip_escapes=True, fallback='pack')


def _str_to_sjis_bytes(text: str) -> bytes:
    """Converts a mixed text/hex-escape string into raw Shift-JIS bytes.

    Literal escape tokens like '\\x81\\xf4' are emitted as raw bytes, while normal
    text is encoded as Shift-JIS. The result is always null-terminated.
    """
    return sjis_encode(text, terminator=True)


def strings_cdata(packs: list, slugs: list, region: str) -> cdata.CData:
    """Per pack its name and two descriptions, "dorothy" (shop flavor) and "sadie" (pack
    display); a missing slot stores the literal "No message".  JP: `name_jp` /
    `descriptions_jp` where a pack has them."""
    cd = cdata.CData().label('shop_strings')
    for slug, pack in zip(slugs, packs):
        name, descs = pack['name'], dict(pack.get('descriptions', {}))
        if region == 'jp':
            name = pack.get('name_jp', name)
            descs.update({k: v for k, v in pack.get('descriptions_jp', {}).items() if v})
        for key, text in (('name', name), ('dorothy', descs.get('dorothy', 'No message')),
                          ('sadie', descs.get('sadie', 'No message'))):
            cd.label(f'{slug}_{key}')
            if region == 'jp':
                cd.glyphs(text)
            else:
                cd.bytes(_str_to_sjis_bytes(text)).balign(2)
    return cd


# ---------------------------------------------------------------------------
# Booster-pack binary data (see RE/research/shop_pack_data.md)
#
# Layout at file offset 0x17F0DCC (all u16 LE; record offsets are relative to
# the blob base 0x097F0000):
#
#   per pack: card ordinals, all rarity tiers concatenated in slot order,
#             then one zero hword if needed so the directory starts on a
#             4-byte boundary,
#             then a fixed 5-slot directory (rarity tiers, common -> secret):
#                 { u16 start_offset; u16 marker 0x097F; u16 count; u16 0 }
#             with all-zero slots for empty tiers.
#   Dorothy's Gift stores no cards (it deals every card the player lacks);
#   its header points into zero padding left after the last real directory.
#   finally the 48-entry header table:
#                 { u16 blob_offset; u16 marker 0x097F;
#                   u16 cards_per_pack; u16 price_dp;
#                   u16 restock_quantity; u16 unlock_code;
#                   u16 initial_stock; u16 0 }
#
#   Header field semantics (from disassembly around 0x08BDAFC/0x08BDB9E):
#     restock_quantity (+8): added to the pack's remaining-stock save byte on
#       each restock tick, clamped so the total never exceeds 99.
#     initial_stock  (+12): stock when the pack first becomes available.
#     Both are stored packed as (value << 1) | flag in the shop save data.
# ---------------------------------------------------------------------------

PACK_DATA_START     = 0x0DCC        # first pack's cards, relative to base

# Rarity-tier slot order used by the fixed 5-slot directories.
_TIER_SLUGS = ['common', 'rare', 'super_rare', 'ultra_rare', 'secret_rare']


def _write_pack_data(packs: list, out_path: str):
    """Emit pack_data.c using labels + C inicializers.

    Every rarity section gets a label; directory/header pointer fields are
    stored as pointer words resolved by the linker."""
    with open(paths.CARD_JSON, 'r', encoding='utf-8') as f:
        cards = json.load(f)
    passcode_to_ordinal = {c['passcode']: c['ordinal'] for c in cards}

    slugs = _make_slugs(packs)
    cd = cdata.CData().label('booster_pack_data')
    header_rows = []

    for slug, pack in zip(slugs, packs):
        assert 'sections' not in pack or pack['sections'], pack['name']
        sections = list(pack.get('sections') or ())
        if not sections:
            dir_label = f'{slug}_dir'
            cd.label(dir_label).hwords16([0] * 20)
            header_rows.append((slug, dir_label, pack))
            continue

        sections += [[]] * (5 - len(sections))
        dir_entries = []
        emitted_odd = False
        for tier_slug, tier in zip(_TIER_SLUGS, sections):
            if not tier:
                dir_entries.append(None)
                continue
            section_label = f'{slug}_{tier_slug}'
            cd.label(section_label).hwords16([passcode_to_ordinal[p] for p in tier])
            dir_entries.append((section_label, len(tier)))
            emitted_odd ^= bool(len(tier) % 2)
        if emitted_odd:
            cd.hwords16([0])
        dir_label = f'{slug}_dir'
        cd.label(dir_label)
        for entry in dir_entries:
            if entry is None:
                cd.hwords16([0] * 4)
            else:
                label, count = entry
                cd.expr_words([f'(u32){label}'], [label]).hwords16([count, 0])
        header_rows.append((slug, dir_label, pack))

    assert len(header_rows) == len(packs)
    cd.label('pack_headers')
    for slug, dir_label, pack in header_rows:
        cd.expr_words([f'(u32){dir_label}'], [dir_label]).hwords16([
            pack['cards_per_pack'], pack['price_dp'],
            pack['restock_quantity'], pack['unlock_code'],
            pack['initial_stock'], 0])

    asmout.write_file(out_path, cd.render('format_shop.py'))
    return cd.byte_count()


def _pack_bins(subdir: str, stem: str) -> tuple[bytes, bytes]:
    base = os.path.join(paths.ROOT, 'tmp', 'gfx', subdir, stem)
    with open(base + '.8bpp', 'rb') as f:
        bmp = f.read()
    with open(base + '.gbapal', 'rb') as f:
        pal = f.read()
    return bmp, pal


def write_pack_art(packs: list, out_path: str) -> None:
    """Emit the booster-pack art region (pointer table, bitmaps, palettes)
    as C data from the derived bins under tmp/gfx/packs/."""
    stems = shop_db.pack_art_stems(packs)
    cd = cdata.CData()
    labels = [f'pack_bmp_{stem}' for stem in stems]
    cd.label('pack_bitmap_table').expr_words(
        [f'(u32){x}' for x in labels], labels)
    bins = {}
    for stem in stems:
        bins[stem] = _pack_bins('packs', stem)
        cd.label(f'pack_bmp_{stem}').bytes(bins[stem][0])
    cd.label('pack_palettes')
    for stem in stems:
        cd.label(f'pack_pal_{stem}').bytes(bins[stem][1])
    asmout.write_file(out_path, cd.render('format_shop.py'))


def write_pack_art_small(packs: list, out_path: str) -> None:
    """Emit the small pack images (pack piles): pointer table, bitmaps and
    palettes as C data from tmp/gfx/packs/small/."""
    stems = shop_db.pack_art_stems(packs)
    cd = cdata.CData()
    labels = [f'pack_small_bmp_{stem}' for stem in stems]
    cd.label('pack_small_bitmap_table').expr_words(
        [f'(u32){x}' for x in labels], labels)
    bins = {}
    for stem in stems:
        bins[stem] = _pack_bins('packs/small', stem)
        cd.label(f'pack_small_bmp_{stem}').bytes(bins[stem][0])
    cd.label('pack_small_palettes')
    for stem in stems:
        cd.label(f'pack_small_pal_{stem}').bytes(bins[stem][1])
    asmout.write_file(out_path, cd.render('format_shop.py'))


def main():
    packs = shop_db.packs()
    if len(packs) > shop_db.ROM_PACKS:
        print(f'warning: {len(packs)} packs, but the game\'s RAM and save hold {shop_db.ROM_PACKS}: the stock of the '
              'rest overwrites the player name (RE/research/shop_pack_data.md, section 2)', file=sys.stderr)

    slugs = _make_slugs(packs)
    os.makedirs(GENERATED_DIR, exist_ok=True)

    os.makedirs(os.path.dirname(STRINGS_OUT), exist_ok=True)
    asmout.write_file(STRINGS_OUT, cdata.render_regions(
        lambda region: strings_cdata(packs, slugs, region), 'format_shop.py'))
    print(f'Generated {STRINGS_OUT}')

    # per-pack {name, dorothy, sadie} offsets into shop_strings, as numbers: the strings are
    # another object, and GAS cannot subtract symbols of two objects
    def offsets_cdata(region):
        cd = strings_cdata(packs, slugs, region)
        return cdata.CData().label('shop_string_offsets').words32(
            cd.label_offset(f'{slug}_{k}') for slug in slugs for k in ('name', 'dorothy', 'sadie'))
    asmout.write_file(OFFSETS_OUT, cdata.render_regions(offsets_cdata, 'format_shop.py'))

    pack_data_len = _write_pack_data(packs, PACK_DATA_OUT)
    print(f'Generated {PACK_DATA_OUT} ({pack_data_len} bytes)')

    write_pack_art(packs, PACK_ART_OUT)
    write_pack_art_small(packs, PACK_ART_SMALL_OUT)
    print(f'Generated {PACK_ART_OUT}')


if __name__ == '__main__':
    main()
