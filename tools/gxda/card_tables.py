"""Per-card rule tables, stored as optional properties of the cards in
src/data/card.json (cards the code references but card.json lacks, cut
cards, sit in src/data/cut_cards.json as {"ordinal": n, <properties>}).
Other cards are named by their card_ordinal slug ("ord_<n>" for cut cards).

  fusion           card 0x17D9678 (label card_type_category_lut, binary
                   searched by result): 16-byte records {u16 result, u16
                   material count, u32 materials[3]}, sorted by result, then
                   a zero record.  [materials] or {"count": n, "materials":
                   [...]} when the count differs (generic materials).
  ritual_spell     0x17D9B90 (ritual_table): u32 {bits 0-12 monster, 13-25
                   ritual spell, 26-31 the monster's level}, sorted by
                   monster, then 0.
  upkeep           0x17D9B78 (upkeep_costs): standby-phase cost, {u16 bits
                   0-13 card, 14-15 kind, u16 amount}, sorted by card;
                   {"lp" | "tribute" | "counters": n}.
  stat_text        0x17F3C4C (card_stat_text): ATK/DEF shown as text ("?",
                   "X000"): {u16 card, char atk[8], char def[8], u16 0},
                   sorted by card; {"atk": text, "def": text}.
  same_name_group  0x17F3BE4 (same_name_cards): cards treated as having the
                   same name; every ordered pair (a, b), a != b, of each
                   group (members by ordinal), groups in number order.
  union_partners   0x17DFE78 (union_partners): monsters a Union monster
                   equips onto, {u16 union, u16 target, u16 target (the
                   first again when there is one), u16 0}, sorted by union.
  contact_fusion   0x17DFF1C (ai_group_dragon_cannon_materials): materials
                   sent from the field to summon a contact fusion, {u16
                   product, u16 materials[3]}, sorted by product (the AI
                   checks the field for them, _F_0806E22C).
  banlist          0x17F2D94 (banlist): {u16 card, u16 values[3]}, sorted by
                   card (binary searched by _F_080C07CC, the column picked
                   by a setting); [a, b, c], values 1-3 (meaning of each
                   value not confirmed).
  ai               0x17DFF44 (ai_special_bank): {"param_a", "param_b"},
                   {u16 card, u16 a, u16 b, u16 0}, sorted by card; read by
                   the AI (_F_0806FD38, _F_0806FF54, ...), meaning unknown.
  related_cards    0x17EDE50: four tables of 28-byte records {u32 bits 0-3
                   kind, 4-19 card, 20-31 count, u32 cards[6]}, sorted by
                   card, binary searched by _F_080B5B64; _F_080B5C7C picks
                   the table from the card's stats: ritual spells
                   (0x17EDE50, kind 2: the ritual monsters) and ritual
                   monsters (0x17EE0B8, kind 2: the ritual spell) are
                   derived from "ritual_spell"; fusion monsters (0x17EE320)
                   and all other cards (0x17EEB54) store {"kind": n,
                   "cards": [...]} (cards sorted; kind 1 = fusion
                   materials, 3-6 seen on other cards: 3 needs (Toon World
                   for Manga Ryu-Ran), 4 belongs with (Exodia pieces), 5
                   named partner/material, 6 supports; not confirmed)."""

import json
import os
import struct

from gxda import asmout, paths, rom

CUT_JSON = os.path.join(paths.DATA_DIR, 'cut_cards.json')
FUSIONS, RITUALS, UPKEEP = 0x17D9678, 0x17D9B90, 0x17D9B78
SAME_NAME, STAT_TEXT, STAT_TEXT_END = 0x17F3BE4, 0x17F3C4C, 0x17F3D14
UNIONS, UNIONS_END = 0x17DFE78, 0x17DFED8   # a pointer table follows
AI_BANK, AI_BANK_END = 0x17DFF44, 0x17DFFA4   # story decks follow
CONTACT, CONTACT_END = 0x17DFF1C, 0x17DFF3C   # the magnet pieces AI group follows
BANLIST, BANLIST_END = 0x17F2D94, 0x17F2F8C
RELATED = 0x17EDE50   # tables A, B, C, D back to back; D ends at 0x17EF8AC
RELATED_END = 0x17EF8AC
REL = struct.Struct('<7I')
UPKEEP_KINDS = ['lp', 'tribute', 'counters']
STAT = struct.Struct('<H8s8sH')


def _names() -> tuple[dict, dict]:
    from gxda.events import enums   # card_ordinal slugs (needs card.json)
    return enums()['card_ordinal']


def _slug(fwd: dict, v: int) -> str:
    return fwd.get(v, f'ord_{v}')


def _ordinal(back: dict, n: str) -> int:
    return int(n[4:]) if n.startswith('ord_') else back[n]


def extract(cards: list) -> list:
    """Add the properties to `cards` (card.json entries); returns the cut
    cards list."""
    fwd, _ = _names()
    by = {c['ordinal']: c for c in cards}
    cut = {}

    def entry(o):
        return by.get(o) or cut.setdefault(o, {'ordinal': o})

    a = FUSIONS
    while True:
        result, count, *mats = struct.unpack('<HH3I', rom.read(a, 16))
        a += 16
        if not result:
            break
        mats = [_slug(fwd, m) for m in mats if m]
        entry(result)['fusion'] = mats if len(mats) == count else {'count': count, 'materials': mats}
    a = RITUALS
    while (u := struct.unpack('<I', rom.read(a, 4))[0]):
        a += 4
        m = entry(u & 0x1FFF)
        assert u >> 26 == m['stats']['level'], hex(a)
        m['ritual_spell'] = _slug(fwd, u >> 13 & 0x1FFF)
    for c, n in struct.iter_unpack('<HH', rom.read(UPKEEP, RITUALS - UPKEEP)):
        entry(c & 0x3FFF)['upkeep'] = {UPKEEP_KINDS[c >> 14]: n}
    for c, atk, df, z in STAT.iter_unpack(rom.read(STAT_TEXT, STAT_TEXT_END - STAT_TEXT)):
        assert z == 0
        entry(c)['stat_text'] = {'atk': atk.rstrip(b'\0').decode('ascii'), 'def': df.rstrip(b'\0').decode('ascii')}
    for u, t1, t2, z in struct.iter_unpack('<4H', rom.read(UNIONS, UNIONS_END - UNIONS)):
        assert z == 0
        entry(u)['union_partners'] = [_slug(fwd, t) for t in ([t1] if t2 == t1 else [t1, t2])]
    for p, *mats in struct.iter_unpack('<4H', rom.read(CONTACT, CONTACT_END - CONTACT)):
        entry(p)['contact_fusion'] = [_slug(fwd, m) for m in mats if m]
    for c, *vals in struct.iter_unpack('<4H', rom.read(BANLIST, BANLIST_END - BANLIST)):
        entry(c)['banlist'] = vals
    for c, pa, pb, z in struct.iter_unpack('<4H', rom.read(AI_BANK, AI_BANK_END - AI_BANK)):
        assert z == 0
        entry(c)['ai'] = {'param_a': pa, 'param_b': pb}
    recs = list(REL.iter_unpack(rom.read(RELATED, RELATED_END - RELATED)))
    for w0, *cs in recs:
        kind, c, n = w0 & 15, w0 >> 4 & 0xFFFF, w0 >> 20
        assert not any(cs[n:]), hex(c)
        if kind != 2:
            entry(c)['related_cards'] = {'kind': kind, 'cards': [_slug(fwd, x) for x in cs[:n]]}
    raw = list(struct.iter_unpack('<HH', rom.read(SAME_NAME, STAT_TEXT - SAME_NAME)))
    i, k = 0, 0
    while i < len(raw):
        g = sorted([raw[i][0]] + [b for x, b in raw[i:i + 64] if x == raw[i][0]])
        n = len(g) * (len(g) - 1)
        assert _pairs(g) == raw[i:i + n], f'0x{SAME_NAME + 4 * i:X}'
        for o in g:
            entry(o)['same_name_group'] = k
        i, k = i + n, k + 1
    return [cut[o] for o in sorted(cut)]


def _related(card: int, kind: int, cs: list) -> bytes:
    assert len(cs) <= 6, card
    return REL.pack(kind | card << 4 | len(cs) << 20, *(cs + [0] * 6)[:6])


def _pairs(g: list) -> list:
    return [(a, b) for a in g for b in g if a != b]


def emit(cards: list, cut: list) -> dict:
    """{generated file name: assembly} for the five tables."""
    _, back = _names()
    every = sorted(cards + cut, key=lambda c: c['ordinal'])
    level = {c['ordinal']: c.get('stats', {}).get('level', 0) for c in every}

    def w(label):
        return asmout.Writer().raw(asmout.header('format_card_tables.py')).label(label)
    fus, rit, upk, stx = w('card_type_category_lut'), w('ritual_table'), w('upkeep_costs'), w('card_stat_text')
    uni, bank, con, ban = w('union_partners'), w('ai_special_bank'), w('ai_group_dragon_cannon_materials'), w('banlist')
    for c in every:
        o = c['ordinal']
        if 'fusion' in c:
            f = c['fusion'] if isinstance(c['fusion'], dict) else {'count': len(c['fusion']), 'materials': c['fusion']}
            assert len(f['materials']) <= 3, o
            fus.hwords([o, f['count']]).words(([_ordinal(back, m) for m in f['materials']] + [0, 0, 0])[:3])
        if 'ritual_spell' in c:
            rit.words([o | _ordinal(back, c['ritual_spell']) << 13 | level[o] << 26])
        if 'upkeep' in c:
            (kind, n), = c['upkeep'].items()
            upk.hwords([o | UPKEEP_KINDS.index(kind) << 14, n])
        if 'union_partners' in c:
            t = [_ordinal(back, x) for x in c['union_partners']]
            assert 1 <= len(t) <= 2, o
            uni.hwords([o, t[0], t[-1], 0])
        if 'contact_fusion' in c:
            m = [_ordinal(back, x) for x in c['contact_fusion']]
            assert len(m) <= 3, o
            con.hwords([o] + (m + [0, 0, 0])[:3])
        if 'banlist' in c:
            assert len(c['banlist']) == 3, o
            ban.hwords([o] + c['banlist'])
        if 'ai' in c:
            bank.hwords([o, c['ai']['param_a'], c['ai']['param_b'], 0])
        if 'stat_text' in c:
            t = c['stat_text']
            stx.bytes(STAT.pack(o, t['atk'].encode('ascii'), t['def'].encode('ascii'), 0))
    fus.hwords([0, 0]).words([0, 0, 0])
    rit.words([0])
    groups = {}
    for c in every:
        if 'same_name_group' in c:
            groups.setdefault(c['same_name_group'], []).append(c['ordinal'])
    same = w('same_name_cards')
    for k in sorted(groups):
        for a, b in _pairs(groups[k]):
            same.hwords([a, b])
    rel = w('related_cards_ritual_spells')
    spells = {}
    for c in every:
        if 'ritual_spell' in c:
            spells.setdefault(_ordinal(back, c['ritual_spell']), []).append(c['ordinal'])
    for s_, ms in sorted(spells.items()):
        rel.bytes(_related(s_, 2, ms))
    rel.label('related_cards_ritual_monsters')
    for c in every:
        if 'ritual_spell' in c:
            rel.bytes(_related(c['ordinal'], 2, [_ordinal(back, c['ritual_spell'])]))
    for label, fusion in (('related_cards_fusions', True), ('related_cards_other', False)):
        rel.label(label)
        for c in every:
            if 'related_cards' in c and (c.get('stats', {}).get('category') == 'Fusion') == fusion:
                r = c['related_cards']
                rel.bytes(_related(c['ordinal'], r['kind'], sorted(_ordinal(back, x) for x in r['cards'])))
    return {'related_cards.S': rel.text(), 'fusions.S': fus.text(), 'rituals.S': rit.text(), 'upkeep_costs.S': upk.text(),
            'card_stat_text.S': stx.text(), 'same_name_cards.S': same.text(),
            'union_partners.S': uni.text(), 'ai_special_bank.S': bank.text(),
            'contact_fusions.S': con.text(), 'banlist.S': ban.text()}
