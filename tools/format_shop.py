#!/usr/bin/env encoding=utf-8
"""
Generates tmp/generated/shop_strings.S from src/data/shop.json.

Converts strings to Shift-JIS bytes and emits them sequentially as explicit bytes.
"""

import json
import os
import re
import struct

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

PACK_BLOB_FILE_BASE = 0x17F0000     # origin for offsets stored in records
PACK_DATA_START     = 0x0DCC        # first pack's cards, relative to base
PACK_HEADERS_START  = 0x2844        # header table start, relative to base


def _write_pack_data(packs: list, out_path: str):
    with open(CARD_JSON, 'r', encoding='utf-8') as f:
        cards = json.load(f)
    passcode_to_ordinal = {c['passcode']: c['ordinal'] for c in cards}

    body = bytearray()
    headers = []
    cursor = PACK_DATA_START

    for pack in packs:
        assert 'sections' not in pack or pack['sections'], pack['name']
        sections = list(pack.get('sections') or ())
        if not sections:
            # Dorothy's Gift deals every card the player lacks, so no card
            # list is stored — but it still gets a directory slot block
            # (five all-zero entries) that its header points at.
            dir_off = cursor
            body += bytes(40)
            cursor += 40
            headers.append([dir_off, 0x97F, pack['cards_per_pack'],
                            pack['price_dp'], pack['restock_quantity'],
                            pack['unlock_code'], pack['initial_stock'], 0])
            continue

        # Fixed five rarity-tier slots (common -> secret); JSON omits
        # trailing empty tiers.
        sections += [[]] * (5 - len(sections))
        slots = []
        for tier in sections:
            if not tier:
                slots.append(None)
                continue
            start = cursor
            for passcode in tier:
                body += struct.pack('<H', passcode_to_ordinal[passcode])
                cursor += 2
            slots.append((start, len(tier)))
        if cursor % 4:
            body += b'\x00\x00'          # pad so the directory is 4-aligned
            cursor += 2
        dir_off = cursor
        for slot in slots:
            if slot is None:
                body += struct.pack('<4H', 0, 0, 0, 0)
            else:
                body += struct.pack('<4H', slot[0], 0x97F, slot[1], 0)
            cursor += 8
        headers.append([dir_off, 0x97F, pack['cards_per_pack'],
                        pack['price_dp'], pack['restock_quantity'],
                        pack['unlock_code'], pack['initial_stock'], 0])

    assert cursor == PACK_HEADERS_START, hex(cursor)
    for rec in headers:
        body += struct.pack('<8H', *rec)

    with open(out_path, 'w', encoding='utf-8') as f:
        f.write(HEADER)
        f.write('@ Booster-pack card lists, rarity directories and header table\n')
        f.write('@ (file range 0x17F0DCC..0x17F2B44). See docstring above.\n')
        f.write('.balign 4\n')
        f.write('booster_pack_data:\n')
        for i in range(0, len(body), 16):
            chunk = body[i:i+16]
            words = ", ".join(f"0x{int.from_bytes(chunk[j:j+2], 'little'):04X}"
                              for j in range(0, len(chunk), 2))
            f.write(f'    .hword {words}\n')

    return len(body)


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
