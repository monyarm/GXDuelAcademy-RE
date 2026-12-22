#!/usr/bin/env python3
"""Extract the full shop database from original.gba into the committed source
file src/data/shop.json.  Output: {"shopkeepers": [...], "packs": [...]};
shopkeepers give each shopkeeper's art offset (body scene + face overlay,
exported by tools/export_shopkeepers.py); packs use the historical schema: 48
packs in display order with name, dorothy/sadie descriptions, rarity-tier card
sections (passcodes), and the header-table metadata.  Edit freely (reset to
vanilla with `make export-shop`, which passes --force).  This explicit reset
tool refuses to overwrite an existing shop.json unless --force is passed.

ROM layout (see RE/research/shop_pack_data.md and format_shop.py):
  0x14EDD78            shop strings region (name, dorothy, sadie per pack,
                       null-terminated Shift-JIS, 2-byte aligned)
  0x17F0000 (base)     pack blob base; record offsets are relative to it
  0x17F0DCC..0x17F2844 card lists + rarity directories
  0x17F2844..0x17F2B44 header table, one 16-byte record per pack:
                       {blob_off u16; marker 0x097F; cards_per_pack;
                        price_dp; restock_quantity; unlock_code;
                        initial_stock; 0}

With --verify, compares against a reference JSON (the pre-extraction
src/data/shop.json snapshot), filling the "No message" defaults.
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom, textcodec  # noqa: E402

JP_STRINGS_OFF = 0x15200A0

NUM_PACKS = 48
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

    # Header table + card lists.
    for i in range(NUM_PACKS):
        rec = header[i * 16:(i + 1) * 16]
        fields = [int.from_bytes(rec[j:j + 2], 'little') for j in range(0, 16, 2)]
        blob_off, marker, cpp, price, restock, unlock, stock, zero = fields
        assert marker == 0x097F and zero == 0, (i, fields)
        p = packs[i]
        p.update({'price_dp': price, 'cards_per_pack': cpp,
                  'restock_quantity': restock, 'unlock_code': unlock,
                  'initial_stock': stock})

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
            p['sections'] = [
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



def extract_region(region: str) -> dict:
    assert region == 'jp'
    jp = open(os.path.join(paths.ROMS_DIR, 'jp.gba'), 'rb').read()
    pos = JP_STRINGS_OFF
    packs = []
    for _ in range(NUM_PACKS):
        vals = []
        for _k in range(3):
            end = jp.index(0, pos)
            vals.append(textcodec.decode_glyphs(jp[pos:end]))
            pos = end + 1
            if pos & 1:
                pos += 1
        packs.append({'name': vals[0], 'descriptions': {'dorothy': vals[1], 'sadie': vals[2]}})
    return {'shopkeepers': SHOPKEEPERS, 'packs': packs}

def main() -> int:
    if '--region' in sys.argv:
        region = sys.argv[sys.argv.index('--region') + 1]
        if region != 'jp':
            if os.path.exists(paths.SHOP_JSON) and '--force' in sys.argv:
                packs = extract()
                with open(paths.SHOP_JSON, 'w', encoding='utf-8') as f:
                    json.dump({'shopkeepers': SHOPKEEPERS, 'packs': packs}, f, ensure_ascii=False, indent=2)
                    f.write('\n')
                print(f'Extracted {len(packs)} {region} packs -> {paths.SHOP_JSON}')
            return 0
        if os.path.exists(paths.SHOP_JSON) and '--force' in sys.argv:
            with open(paths.SHOP_JSON, encoding='utf-8') as f:
                base = json.load(f)
            jp = extract_region(region)
            assert len(base['packs']) == len(jp['packs'])
            for bp, jpp in zip(base['packs'], jp['packs']):
                if jpp['name'] != bp['name']:
                    bp['name_jp'] = jpp['name']
                # reset previous JP overrides before writing the current extraction
                bp.pop('descriptions_jp', None)
                bd = bp.get('descriptions', {})
                patch = {}
                for who in ('dorothy', 'sadie'):
                    val = jpp.get('descriptions', {}).get(who, '')
                    if val and val != bd.get(who) and val != 'No message':
                        patch[who] = val
                if patch:
                    bp['descriptions_jp'] = patch
            with open(paths.SHOP_JSON, 'w', encoding='utf-8') as f:
                json.dump(base, f, ensure_ascii=False, indent=2)
                f.write('\n')
            print(f'Merged {region} strings into {paths.SHOP_JSON}')
        return 0
    out_path = paths.SHOP_JSON
    if len(sys.argv) > 2 and sys.argv[1] == '--verify':
        packs = extract()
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

    if os.path.exists(out_path) and '--force' not in sys.argv:
        print('refusing to overwrite committed shop.json '
              '(use `make export-shop` or --force)', file=sys.stderr)
        return 1
    packs = extract()
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, 'w', encoding='utf-8') as f:
        json.dump({'shopkeepers': SHOPKEEPERS, 'packs': packs}, f, ensure_ascii=False, indent=2)
        f.write('\n')
    print(f'Extracted {len(packs)} packs -> {out_path}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
