#!/usr/bin/env python3
"""Extract the shop database into the committed source files
src/data/shop/<pack slug>.json, one per booster pack: "id" (display order, also
the ROM order), name, dorothy/sadie descriptions, rarity-tier card sections
(passcodes) and the header-table metadata, with the JP texts as name_jp /
descriptions_jp when roms/jp.gba is present; and the shopkeepers' art offsets
(body scene + face overlay, exported by tools/export_shopkeepers.py) into
src/data/shop.json, keeping its other keys.  Edit freely (reset to vanilla with
`make export-shop`, which passes --force); without --force existing files are
never overwritten.

ROM layout (see docs/RE/research/shop_pack_data.md and format_shop.py):
  0x14EDD78            shop strings region (name, dorothy, sadie per pack,
                       null-terminated Shift-JIS, 2-byte aligned)
  0x17F0000 (base)     pack blob base; record offsets are relative to it
  0x17F0DCC..0x17F2844 card lists + rarity directories
  0x17F2844..0x17F2B44 header table, one 16-byte record per pack:
                       {blob_off u16; marker 0x097F; cards_per_pack;
                        price; restock_amount; restock_interval_weeks;
                        sold_per_day; 0}

With --verify <ref>, compares against a reference JSON (a list of packs or
{"packs": [...]}), filling the "No message" defaults.
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom, shop, textcodec  # noqa: E402

JP_STRINGS_OFF = 0x15200A0

NUM_PACKS = shop.ROM_PACKS
TIERS = ['common', 'rare', 'super_rare', 'ultra_rare', 'secret_rare']
DEFAULT_DESC = 'No message'

STRINGS_OFF = 0x14EDD78
STRINGS_END = 0x14EEF58
BLOB_BASE = 0x17F0000
HEADER_TABLE_OFF = 0x17F2844
# Shopkeeper art (file offsets): a body scene immediately followed by its
# face overlay; _F_080D7104 picks one of the two bodies by shopkeeper.
SHOPKEEPERS = [{'key': 'dorothy', 'name': 'Dorothy', 'art': '0x15234A4'},
               {'key': 'sadie', 'name': 'Sadie', 'art': '0x1526480'}]


def _read_dir_string(data: bytes, pos: int) -> tuple:
    end = data.index(b'\x00\x00' if False else b'\x00', pos)
    text = textcodec.decode(data[pos:end])
    nxt = end + 1
    if nxt % 2:     # strings are 2-byte aligned
        nxt += 1
    return text, nxt


def extract() -> list:
    data = rom.read(STRINGS_OFF, STRINGS_END - STRINGS_OFF)
    header = rom.read(HEADER_TABLE_OFF, NUM_PACKS * 16)
    ord_to_pc = {}
    cards = json.load(open(paths.CARD_JSON, encoding='utf-8')) \
        if os.path.exists(paths.CARD_JSON) else None

    # Strings come first: three per pack, sequentially.
    packs = []
    pos = 0
    for _ in range(NUM_PACKS):
        name, pos = _read_dir_string(data, pos)
        dorothy, pos = _read_dir_string(data, pos)
        sadie, pos = _read_dir_string(data, pos)
        packs.append({'name': name, 'dorothy': dorothy, 'sadie': sadie})
    assert pos == len(data), (hex(pos), hex(len(data)))

    # Header table + card lists.  The kind, the restocking offset and the sale conditions are code,
    # not in the tables: kept from shop/.
    kept = {p['id']: p for p in shop.packs()}
    for i in range(NUM_PACKS):
        rec = header[i * 16:(i + 1) * 16]
        fields = [int.from_bytes(rec[j:j + 2], 'little') for j in range(0, 16, 2)]
        blob_off, marker, cpp, price, restock, weeks, sales, zero = fields
        assert marker == 0x097F and zero == 0, (i, fields)
        p = packs[i]
        p['kind'] = kept[i]['kind']
        p.update({'price': price, 'cards_per_pack': cpp,
                  'restock_amount': restock, 'restock_interval_weeks': weeks})
        if 'restock_week_offset' in kept[i]:
            p['restock_week_offset'] = kept[i]['restock_week_offset']
        p['sold_per_day'] = sales
        if 'condition' in kept[i]:
            p['condition'] = kept[i]['condition']

        sections = []
        dir_off = BLOB_BASE + blob_off
        directory = rom.read(dir_off, 5 * 8)
        for slot in range(5):
            start, m2, count, z2 = (
                int.from_bytes(directory[slot * 8 + j:slot * 8 + j + 2],
                               'little') for j in range(0, 8, 2))
            if start == 0 and count == 0:
                sections.append(None)     # empty tier (interior)
                continue
            assert m2 == 0x097F and z2 == 0, (i, slot)
            raw = rom.read(BLOB_BASE + start, count * 2)
            ords = [int.from_bytes(raw[k:k + 2], 'little')
                    for k in range(0, len(raw), 2)]
            sections.append(ords)
        # Historical schema omits trailing empty tiers.
        while sections and sections[-1] is None:
            sections.pop()

        if any(s is not None for s in sections):
            assert cards is not None, \
                'card.json must exist to map pack ordinals to passcodes'
            by_ord = {c['ordinal']: c['passcode'] for c in cards}
            p['cards'] = [
                None if tier is None else [by_ord[o] for o in tier]
                for tier in sections]

    # Historical schema omits descriptions equal to the default.
    out = []
    for p in packs:
        descs = {}
        for who in ('dorothy', 'sadie'):
            if p[who] != DEFAULT_DESC:
                descs[who] = p[who]
        entry = {k: v for k, v in p.items()
                 if k not in ('dorothy', 'sadie')}
        if descs:
            entry['descriptions'] = descs
        out.append(entry)
    return out



def merge_jp(packs: list) -> None:
    """Add the JP ROM's texts where they differ; without a JP ROM keep the ones already in shop/."""
    path = os.path.join(paths.ROMS_DIR, 'jp.gba')
    if not os.path.exists(path):
        old = {p['name']: p for p in shop.packs()} if os.path.isdir(paths.SHOP_DIR) else {}
        for p in packs:
            p.update({k: v for k, v in old.get(p['name'], {}).items() if k.endswith('_jp')})
        return
    with open(path, 'rb') as f:
        jp = f.read()
    pos = JP_STRINGS_OFF
    for p in packs:
        texts = []
        for _ in range(3):
            end = jp.index(0, pos)
            texts.append(textcodec.decode_glyphs(jp[pos:end]))
            pos = end + 1 + (end + 1) % 2       # strings are 2-byte aligned
        if texts[0] != p['name']:
            p['name_jp'] = texts[0]
        descs = {who: t for who, t in zip(('dorothy', 'sadie'), texts[1:])
                 if t not in ('', DEFAULT_DESC, p.get('descriptions', {}).get(who))}
        if descs:
            p['descriptions_jp'] = descs


def main() -> int:
    if len(sys.argv) > 2 and sys.argv[1] == '--verify':
        packs = extract()
        merge_jp(packs)
        with open(sys.argv[2], encoding='utf-8') as f:
            ref = json.load(f)
        ref = ref['packs'] if isinstance(ref, dict) else ref
        mismatches = 0
        for i, (got, want) in enumerate(zip(packs, ref), 1):
            g = json.loads(json.dumps(got))
            w = json.loads(json.dumps(want))
            # Normalize defaults on both sides.
            g.setdefault('descriptions', {})['sadie'] = \
                g.get('descriptions', {}).get('sadie', DEFAULT_DESC)
            w.setdefault('descriptions', {})['sadie'] = \
                w.get('descriptions', {}).get('sadie', DEFAULT_DESC)
            if g != want and g != w:
                mismatches += 1
                if mismatches <= 5:
                    print(f'pack {i} ({want.get("name")}):')
                    print(f'  extracted: {json.dumps(g, ensure_ascii=False)[:200]}')
                    print(f'  reference: {json.dumps(w, ensure_ascii=False)[:200]}')
        if mismatches or len(packs) != len(ref):
            print(f'{mismatches} mismatches ({len(packs)} vs {len(ref)} packs)')
            return 1
        print(f'verified: all {len(packs)} packs match reference')
        return 0

    if (os.path.exists(paths.SHOP_JSON) or os.path.isdir(paths.SHOP_DIR)) and '--force' not in sys.argv:
        print('refusing to overwrite the committed shop data '
              '(use `make export-shop` or --force)', file=sys.stderr)
        return 1
    packs = extract()
    merge_jp(packs)
    shop.save_packs(packs)
    data = shop.load() if os.path.exists(paths.SHOP_JSON) else {}
    data['shopkeepers'] = SHOPKEEPERS
    with open(paths.SHOP_JSON, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
        f.write('\n')
    print(f'Extracted {len(packs)} packs -> {paths.SHOP_DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
