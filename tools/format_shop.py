#!/usr/bin/env encoding=utf-8
"""
Generates tmp/generated/shop_strings.S from src/data/shop.json.

Converts strings to Shift-JIS bytes and emits them sequentially as explicit bytes.
"""

import json
import os
import re

from format_cards import CARD_JSON, HEADER

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SHOP_JSON     = os.path.join(BASE, 'src', 'data', 'shop.json')
GENERATED_DIR = os.path.join(BASE, 'tmp', 'generated')
OUTPUT_S      = os.path.join(GENERATED_DIR, 'shop_strings.S')
PACK_DATA_OUT = os.path.join(GENERATED_DIR, 'pack_data.S')


def _slugify(name: str) -> str:
    clean = re.sub(r'\\x[0-9a-fA-F]{2}', '', name)
    slug  = re.sub(r'[^a-zA-Z0-9]+', '_', clean).strip('_').lower()
    return slug or 'pack'


def _make_slugs(packs: list) -> list:
    slugs = []
    seen: dict = {}
    for pack in packs:
        base = f'shop_pack_{_slugify(pack["name"])}'
        if base in seen:
            seen[base] += 1
            slugs.append(f'{base}_{seen[base]}')
        else:
            seen[base] = 0
            slugs.append(base)
    return slugs


def _str_to_sjis_bytes(text: str) -> bytes:
    """Converts a mixed text/hex-escape string into raw Shift-JIS bytes.

    Literal escape tokens like '\\x81\\xf4' are emitted as raw bytes, while normal
    text is encoded as Shift-JIS. The result is always null-terminated.
    """
    out = bytearray()
    last = 0

    for match in re.finditer(r'\\x([0-9a-fA-F]{2})', text):
        if match.start() > last:
            out.extend(text[last:match.start()].encode('shift_jis', errors='strict'))
        out.append(int(match.group(1), 16))
        last = match.end()

    if last < len(text):
        out.extend(text[last:].encode('shift_jis', errors='strict'))

    if not out or out[-1] != 0x00:
        out.append(0x00)

    return bytes(out)


def _emit_byte_directive(f, label: str, data_bytes: bytes):
    """Writes an explicit label, its byte data sequence, and enforces 2-byte alignment."""
    f.write(f'{label}:\n')
    # Formats array into strings of decimal or hex bytes: .byte 0x81, 0xf4, 0x54...
    byte_str = ", ".join(f"0x{b:02X}" for b in data_bytes)
    f.write(f'    .byte {byte_str}\n')
    f.write('    .balign 2\n')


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
    """Emit pack_data.S using labels + assembler expressions.

    Every rarity section gets a label; directory/header offset fields are
    emitted as `<section_label> - shop_pack_base`, so no offsets are ever
    computed here — the assembler/linker resolve them against the real
    layout.  `shop_pack_base` itself is a label in main.S placed at file
    offset 0x17F0000 (inside the preceding incbin), where the original
    record offsets originate.
    """
    with open(CARD_JSON, 'r', encoding='utf-8') as f:
        cards = json.load(f)
    passcode_to_ordinal = {c['passcode']: c['ordinal'] for c in cards}

    slugs = _make_slugs(packs)
    out = [HEADER,
           '@ Booster-pack card lists, rarity directories and header table\n'
           '@ (file range 0x17F0DCC..0x17F2B44). See docstring above.\n'
           '@ Offsets are expressed relative to the shop_pack_base label\n'
           '@ (defined in main.S at file offset 0x17F0000).\n'
           '\n'
           'booster_pack_data:\n']
    header_rows = []

    def emit_hwords(values, indent='    '):
        for i in range(0, len(values), 8):
            chunk = ', '.join(f'0x{v & 0xFFFF:04X}' for v in values[i:i+8])
            out.append(f'{indent}.hword {chunk}\n')

    for slug, pack in zip(slugs, packs):
        assert 'sections' not in pack or pack['sections'], pack['name']
        sections = list(pack.get('sections') or ())
        if not sections:
            # Dorothy's Gift deals every card the player lacks, so no card
            # list is stored — but it still gets a five-slot all-zero
            # directory that its header points at.
            out.append(f'\n@ {pack["name"]}: no stored card list\n')
            dir_label = f'{slug}_dir'
            out.append(f'{dir_label}:\n')
            emit_hwords([0] * 20)
            header_rows.append((slug, dir_label, pack))
            continue

        # Fixed five rarity-tier slots (common -> secret); JSON omits
        # trailing empty tiers.
        sections += [[]] * (5 - len(sections))
        out.append(f'\n@ {pack["name"]}\n')
        dir_entries = []
        emitted_odd = False          # odd number of card bytes so far?
        for tier_slug, tier in zip(_TIER_SLUGS, sections):
            if not tier:
                dir_entries.append(None)
                continue
            section_label = f'{slug}_{tier_slug}'
            out.append(f'{section_label}:\n')
            emit_hwords([passcode_to_ordinal[p] for p in tier])
            dir_entries.append((section_label, len(tier)))
            emitted_odd ^= bool(len(tier) % 2)
        if emitted_odd:
            # pad so the directory starts on a 4-byte boundary
            out.append('    .hword 0               @ align directory\n')
        dir_label = f'{slug}_dir'
        out.append(f'{dir_label}:\n')
        for entry in dir_entries:
            if entry is None:
                emit_hwords([0] * 4)
            else:
                label, count = entry
                out.append(f'    .hword {label} - shop_pack_base\n')
                out.append(f'    .hword 0x097F, {count}, 0\n')
        header_rows.append((slug, dir_label, pack))

    assert len(header_rows) == len(packs)
    out.append('\n@ Header table (one 16-byte record per pack, shop display order)\n')
    for slug, dir_label, pack in header_rows:
        out.append(f'    .hword {dir_label} - shop_pack_base, 0x097F, '
                   f'{pack["cards_per_pack"]}, {pack["price_dp"]}, '
                   f'{pack["restock_quantity"]}, {pack["unlock_code"]}, '
                   f'{pack["initial_stock"]}, 0'
                   f'   @ {pack["name"]}\n')

    with open(out_path, 'w', encoding='utf-8') as f:
        f.writelines(out)
    return sum(len(line) for line in out)


def main():
    with open(SHOP_JSON, 'r', encoding='utf-8') as f:
        packs = json.load(f)

    slugs = _make_slugs(packs)
    os.makedirs(GENERATED_DIR, exist_ok=True)

    with open(OUTPUT_S, 'w', encoding='utf-8') as f:
        f.write('@ Generated by tools/format_shop.py — do not edit manually\n\n')
        f.write('shop_strings:\n')

        for slug, pack in zip(slugs, packs):
            # Process and write Pack Name
            name_bytes = _str_to_sjis_bytes(pack['name'])
            _emit_byte_directive(f, f'{slug}_name', name_bytes)

            # Descriptions: "dorothy" (shop flavor) and "sadie" (pack
            # display); missing slots store the literal "No message".
            descs = pack.get('descriptions', {})
            dorothy_bytes = _str_to_sjis_bytes(descs.get('dorothy', 'No message'))
            _emit_byte_directive(f, f'{slug}_dorothy', dorothy_bytes)

            sadie_bytes = _str_to_sjis_bytes(descs.get('sadie', 'No message'))
            _emit_byte_directive(f, f'{slug}_sadie', sadie_bytes)

    print(f'Generated {OUTPUT_S}')

    pack_data_len = _write_pack_data(packs, PACK_DATA_OUT)
    print(f'Generated {PACK_DATA_OUT} ({pack_data_len} bytes)')


if __name__ == '__main__':
    main()
