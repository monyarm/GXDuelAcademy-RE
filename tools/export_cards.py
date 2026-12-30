#!/usr/bin/env python3
"""Extract the full card database from roms/us.gba into the committed source
file src/data/card.json.  The output uses the historical schema (1200 entries,
game card index order): passcode, ordinal, name, description, and semantic
stats unpacked from the packed stat word, plus the optional rule-table
properties of tools/gxda/card_tables.py (cut cards: src/data/cut_cards.json).
Downstream generators consume this file like any other data file; edit it
freely (reset to vanilla with `make export-cards`, which passes --force).
This explicit reset tool refuses to overwrite existing card.json/cut_cards.json
unless --force is passed.

ROM layout (bus addresses; see docs/RE/tables.txt and docs/RE/research/*.md):
  0x08F243CC  packed stat words   (1201 u32, dummy [0])
  0x08F25690  name strings        (null-terminated ASCII + raw-byte codes)
  0x08F2A690  name offset table   (1200 u32, cards 1..1200)
  0x08F2B950  description strings
  0x08F58294  desc offset table   (1201 u32, dummy [0])
  0x08FA8624  ordinals            (1201 u16, dummy [0]; file 0x7A8624)
  0x08FA8F88  password keys       (hashed; see format_cards docstring)

With --verify, the output is compared against a reference JSON
(the pre-extraction src/data/card.json snapshot) field by field.
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import card_tables, cardtext, paths, rom, textcodec  # noqa: E402
from gxda import types as _types  # noqa: E402

NUM_CARDS = 1200

STATS_WORD_OFF = paths.off(0x08F243CC)
NAME_BASE_OFF = paths.off(0x08F25690)
NAME_OFFSETS_OFF = paths.off(0x08F2A690)
DESC_BASE_OFF = paths.off(0x08F2B950)
DESC_OFFSETS_OFF = paths.off(0x08F58294)
ORDINALS_OFF = paths.off(0x087A8624)
PASSWORD_KEYS_OFF = paths.off(0x087A8F88)
JP_NAME_OFFSETS_OFF = paths.off(0x08F59EBC)   # 1201 u32 (dummy [0])
JP_NAME_BASE_OFF = paths.off(0x08F5B180)      # F0-F2 glyph pairs, 00 00 end
JP_NAME_POOL_SIZE = 0xF61184 - 0xF5B180

# Japanese release card layout (file offsets; data shifted +0x2C190 from US)
JP_CARD_NAMES_OFF = 0x0F25110
JP_CARD_NAME_OFFSETS_OFF = 0x0F29D0C
JP_CARD_DESCS_OFF = 0x0F3128C
JP_CARD_DESC_OFFSETS_OFF = 0x0F56324
JP_ROM_PATH = os.path.join(paths.ROMS_DIR, 'jp.gba')

PASSWORD_DUMMY_KEY = 1376767222  # keys[0], unused by the game


def _read_cstring(data: bytes, start: int) -> str:
    """ROM text bytes -> mixed string via the shared codec.

    Printable ASCII passes through; registered F0-F2 user codes become
    {{name}} tokens (sjis_ext.json); anything else becomes \\xNN escapes.
    """
    end = data.index(b'\x00', start)
    return textcodec.decode(data[start:end])


def unpack_stats(word: int, types: '_types.Types | None' = None) -> dict:
    """Inverse of format_cards.pack_card_stats.

    Spell/Trap cards carry only {category, type}: their words hold no
    ATK/DEF/attribute information beyond fixed markers.  Codes resolve
    through src/data/types.json.
    """
    t = types or _types.Types()
    race = (word >> 20) & 31
    if t.race_by_code(race)['key'] in ('spell', 'trap'):
        return {'category': t.race_by_code(race)['en'],
                'type': t.subtype_name((word >> 17) & 7)}
    return {'category': t.category_name((word >> 18) & 3),
            'type': t.race_by_code(race).get('en') or
                    t.race_by_code(race)['key'],
            'attribute': t.attr_name((word >> 29) & 7),
            'level': (word >> 25) & 15,
            'atk': ((word >> 9) & 511) * 10,
            'def': (word & 511) * 10}


def password_from_key(key: int, n: int) -> str:
    """Reverse the in-game password hash (see format_cards.py docstring).

    Returns the canonical form with leading zeros stripped, matching the
    historical card.json representation.
    """
    padding = ((n * 0x343FD + 0x269EC3) >> 16) | 0x9EC30000
    h = key ^ padding
    digits = []
    for i in range(8):
        d = (h >> (4 * (7 - i))) & 15
        assert d <= 9, f'card {n}: hash digit {d} not decimal'
        digits.append(str(d))
    return ''.join(digits).lstrip('0') or '0'


def _jp_string(jp: bytes, base: int, start: int, end: int) -> bytes:
    """Read a NUL-terminated string from a JP pool slice."""
    pos = jp.find(b'\x00', base + start, base + end)
    if pos < 0:
        pos = base + end
    return jp[base + start:pos]


def _offset_table(jp: bytes, table_off: int, count: int) -> list:
    return [int.from_bytes(jp[table_off + i * 4:table_off + i * 4 + 4], 'little')
            for i in range(count)]


def attach_jp_fields(cards: list, jp_path: str = None) -> list:
    """Attach Japanese-release localized card fields to US card entries.

    Adds `name_jp` / `description_jp` (mixed ASCII/custom
    glyph Unicode decoded through font_codes.json) for every card.  The JP
    ROM's extra English tables are derived from the US fields by
    format_cards.py using the `card_text_transforms` in src/data/regions.jsonc.
    """
    jp_path = jp_path or JP_ROM_PATH
    if not os.path.exists(jp_path):
        raise FileNotFoundError(f'JP ROM not found: {jp_path}')
    jp = open(jp_path, 'rb').read()

    name_offs = _offset_table(jp, JP_CARD_NAME_OFFSETS_OFF, NUM_CARDS + 1)
    name_end = JP_CARD_NAME_OFFSETS_OFF - JP_CARD_NAMES_OFF
    desc_offs = _offset_table(jp, JP_CARD_DESC_OFFSETS_OFF, NUM_CARDS + 1)
    desc_end = JP_CARD_DESC_OFFSETS_OFF - JP_CARD_DESCS_OFF

    for i, card in enumerate(cards, 1):
        raw = _jp_string(jp, JP_CARD_NAMES_OFF, name_offs[i],
                         name_offs[i + 1] if i < NUM_CARDS else name_end)
        text = textcodec.decode_glyphs(raw)
        if textcodec.encode_glyphs(text) != raw:
            raise ValueError(f'JP localized name roundtrip failed for card {i}')
        card['name_jp'] = text

        raw = _jp_string(jp, JP_CARD_DESCS_OFF, desc_offs[i],
                         desc_offs[i + 1] if i < NUM_CARDS else desc_end)
        text = textcodec.decode_glyphs(raw)
        if textcodec.encode_glyphs(text) != raw:
            raise ValueError(f'JP localized description roundtrip failed for card {i}')
        card['description_jp'] = text
    return cards


def extract(jp_path: str = None) -> list:
    data = rom.read(STATS_WORD_OFF, 4 * (NUM_CARDS + 1))
    name_offs = rom.read(NAME_OFFSETS_OFF, 4 * NUM_CARDS)
    desc_offs = rom.read(DESC_OFFSETS_OFF, 4 * (NUM_CARDS + 1))
    ordinals = rom.read(ORDINALS_OFF, 2 * (NUM_CARDS + 1))
    keys = rom.read(PASSWORD_KEYS_OFF, 4 * (NUM_CARDS + 1))

    # String pools are large; read them whole once.
    name_pool_end = NAME_BASE_OFF + max(
        int.from_bytes(name_offs[i * 4:i * 4 + 4], 'little')
        for i in range(NUM_CARDS)) + 256
    desc_base_max = DESC_BASE_OFF + int.from_bytes(desc_offs[-4:], 'little') + 512
    name_pool = rom.read(NAME_BASE_OFF, name_pool_end - NAME_BASE_OFF)
    desc_pool = rom.read(DESC_BASE_OFF, desc_base_max - DESC_BASE_OFF)

    jp_offs = rom.read(JP_NAME_OFFSETS_OFF, 4 * (NUM_CARDS + 1))
    jp_pool = rom.read(JP_NAME_BASE_OFF, JP_NAME_POOL_SIZE)

    def jp_name(i: int) -> str:
        s = e = int.from_bytes(jp_offs[i * 4:i * 4 + 4], 'little')
        while jp_pool[e:e + 2] != b'\0\0':
            e += 2
        return textcodec.decode_jp(jp_pool[s:e])

    cards = []
    for i in range(1, NUM_CARDS + 1):
        word = int.from_bytes(data[i * 4:i * 4 + 4], 'little')
        noff = int.from_bytes(name_offs[(i - 1) * 4:(i - 1) * 4 + 4], 'little')
        doff = int.from_bytes(desc_offs[i * 4:i * 4 + 4], 'little')
        ordinal = int.from_bytes(ordinals[i * 2:i * 2 + 2], 'little')
        key = int.from_bytes(keys[i * 4:i * 4 + 4], 'little')

        # Bounds-check against the slice we actually read.
        assert noff < len(name_pool), (i, hex(noff))
        assert doff < len(desc_pool), (i, hex(doff))
        cards.append({
            'passcode': password_from_key(key, i),
            'ordinal': ordinal,
            'name': _read_cstring(name_pool, noff),
            'name_jp_sort': jp_name(i),
            'description': _read_cstring(desc_pool, doff),
            'stats': unpack_stats(word),
        })
    attach_jp_fields(cards, jp_path)
    for field, region in (('description', 'us'), ('description_jp', 'jp')):
        for card, text in zip(cards, cardtext.collapse(cards, [c[field] for c in cards], region)):
            card[field] = text
    return cards


def main() -> int:
    out_path = paths.CARD_JSON
    argv = sys.argv[1:]
    jp_path = None
    if '--jp-rom' in argv:
        i = argv.index('--jp-rom')
        jp_path = argv[i + 1]
        del argv[i:i + 2]
    verify = len(argv) > 1 and argv[0] == '--verify'
    if not verify and '--force' not in argv and (
            os.path.exists(out_path) or os.path.exists(card_tables.CUT_JSON)):
        print('refusing to overwrite committed card data '
              '(use `make export-cards` or --force)', file=sys.stderr)
        return 1
    cards = extract(jp_path)

    if verify:
        with open(argv[1], encoding='utf-8') as f:
            ref = json.load(f)

        from format_cards import pack_card_stats

        def norm(text: str) -> str:
            return textcodec._substitute_tokens(text)

        mismatches = 0
        for i, (got, want) in enumerate(zip(cards, ref), 1):
            # Stats compare semantically: re-pack both sides and compare
            # words, so redundant dict-shape quirks in the reference
            # (e.g. card 1033's explicit zero fields) don't count.  Text
            # fields compare after token substitution so legacy raw
            # escapes and named tokens are equivalent.
            stats_equal = (pack_card_stats(got['stats'])
                           == pack_card_stats(want['stats']))
            others_equal = all(
                got[k] == want[k] for k in ('passcode', 'ordinal')
            ) and all(norm(got[k]) == norm(want[k])
                      for k in ('name', 'description'))
            if not (stats_equal and others_equal):
                mismatches += 1
                if mismatches <= 5:
                    print(f'card {i} mismatch:\n  extracted: '
                          f'{json.dumps(got, ensure_ascii=False)[:200]}\n'
                          f'  reference: '
                          f'{json.dumps(want, ensure_ascii=False)[:200]}')
        if mismatches or len(cards) != len(ref):
            print(f'{mismatches} mismatches ({len(cards)} vs {len(ref)} cards)')
            return 1
        print(f'verified: all {len(cards)} cards match reference')
        return 0

    from gxda import rom_predicates
    kept, old = {}, []
    for path in (out_path, card_tables.CUT_JSON):
        if os.path.exists(path):
            with open(path, encoding='utf-8') as f:
                committed = json.load(f)
            kept |= rom_predicates.kept_traits(committed)
            old += committed

    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    if os.path.exists(card_tables.CUT_JSON):   # re-extracted with the rule tables below
        os.unlink(card_tables.CUT_JSON)
    with open(out_path, 'w', encoding='utf-8') as f:
        json.dump(cards, f, ensure_ascii=False, indent=1)
        f.write('\n')
    from format_card_tables import ensure   # adds the rule-table properties + cut_cards.json
    ensure()
    # Evaluate the ROM's card trait predicates and attach subtypes/traits
    # to card.json plus anything only referenced as a cut ordinal.
    with open(out_path, encoding='utf-8') as f:
        cards = json.load(f)
    with open(card_tables.CUT_JSON, encoding='utf-8') as f:
        cut = json.load(f)
    card_tables.restore_fusion_kinds(cards, old)
    cut = rom_predicates.attach_traits(cards, cut)
    rom_predicates.verify_traits(cards, cut)
    rom_predicates.restore_traits(cards + cut, kept)
    for card in cards + cut:
        card_tables.drop_trait_handler(card)
    with open(out_path, 'w', encoding='utf-8') as f:
        json.dump(cards, f, ensure_ascii=False, indent=1)
        f.write('\n')
    with open(card_tables.CUT_JSON, 'w', encoding='utf-8') as f:
        json.dump(cut, f, ensure_ascii=False, indent=1)
        f.write('\n')
    print(f'Extracted {len(cards)} cards -> {out_path}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
