"""Per-card rule tables, stored as optional properties of the cards in
src/data/card.json (cards the code references but card.json lacks, cut
cards, sit in src/data/cut_cards.json as {"ordinal": n, <properties>}).
Other cards are named by their card_ordinal slug ("ord_<n>" for cut cards).

  fusion           card 0x17D9678 (label fusion_table, binary
                   searched by result): 16-byte records {u16 result, u16
                   material count, u32 materials[3]}, sorted by result, then
                   a zero record.  A material is a card, or any monster of a
                   kind: {"race": "Dragon", "count": 5} (count 1 if absent).
                   The table has only the cards and the count; the kinds are
                   cases in the code (generic_fusion says which shapes it has).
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
  ai               0x17DFF44 (banish_costs): {"param_a", "param_b"},
                   {u16 card, u16 a, u16 b, u16 0}, sorted by card; read by
                   the AI (_F_0806FD38, _F_0806FF54, ...), meaning unknown.
  related_cards    0x17EDE50: four tables of 28-byte records {u32 bits 0-3
                   kind, 4-19 card, 20-31 count, u32 cards[6]}, sorted by
                   card, binary searched by _F_080B5B64; _F_080B5C7C picks
                   the table from the card's stats: ritual spells
                   (0x17EDE50, kind 2: the ritual monsters) and ritual
                   monsters (0x17EE0B8, kind 2: the ritual spell) are
                   derived from "ritual_spell"; fusion monsters (0x17EE320,
                   kind 1) from fusion_lineage(); all other cards
                   (0x17EEB54) store {"kind": name, "cards": [...]} (cards
                   sorted; RELATED_KINDS, meanings in
                   src/include/structs/RelatedCards.h), or in place of
                   "cards" a group: {"archetype": key} (archetypes.jsonc)
                   or {"same_name": card} (that card's same_name_group),
                   both without cut cards.  A stored record replaces a
                   derived one.
  effect           0x17D9BEC (card_effect_table): 28-byte records {u32 card,
                   handler, flags, hooks[4]}, sorted by card, binary
                   searched by _F_0806162C (901 records).  handler (+4)
                   resolves the effect (_F_08023D6C, _F_0803D4E4,
                   RunBorrowedEffect, _F_0806629C); flags (+8, omitted when
                   0xFFFFFFFF; _F_0800F6E0, _F_0800F898, _F_080303D8,
                   _F_08077FA8); then optional callbacks, keys omitted when
                   null: can_target (+12, whether a valid target / field
                   state exists: Raigeki "opponent has a monster", equips
                   "a monster to equip"; _F_080616B8, _F_080303D8),
                   condition (+16, when it may activate: Mirror Force
                   "attack declared", Pot of Greed "can draw"), cost (+20:
                   discard 1, pay LP; _F_08066088, _F_080595CC),
                   select_target (+24: equip target, Graveyard card;
                   _F_08066194).  {"handler": name, "flags": n,
                   <hook>: name}, or just the handler name when that is
                   all, or without "handler" when a trait of the card
                   says it (TRAIT_HANDLERS); a name is a function
                   label, "label+0xN" inside one, or F_<ADDR> (Thumb bit implied).  Names come from the last
                   build's tmp/rebuilt.elf; without one (a fresh clone)
                   they are F_<ADDR>, which the emitter writes as numbers
                   when no such label exists.
  password_cost    0x17F3594 (password_costs): DP the password machine
                   charges for a card (default 1000), {u16 flags, u16 card,
                   u32 dp}, sorted by card, binary searched by _F_080D5B0C
                   for _F_080D5B88; flags bit 0 refuses the password
                   ("password_blocked": true, dp 0).
  field_bonus      0x17D621C (field_bonuses): the field spells' ATK/DEF
                   change by race, s16[24] per card (index = race code)
                   for the consecutive cards from 0x10F0 (Forest .. Yami),
                   read by _F_08012460; {race key: amount}, zeros omitted."""

import bisect
import json
import os
import re
import struct
import subprocess

from gxda import asmout, cards, cdata, paths, rom

CUT_JSON = os.path.join(paths.DATA_DIR, 'cut_cards.json')
FUSIONS, RITUALS, UPKEEP = 0x17D9678, 0x17D9B90, 0x17D9B78
SAME_NAME, STAT_TEXT, STAT_TEXT_END = 0x17F3BE4, 0x17F3C4C, 0x17F3D14
UNIONS, UNIONS_END = 0x17DFE78, 0x17DFED8   # a pointer table follows
AI_BANK, AI_BANK_END = 0x17DFF44, 0x17DFFA4   # story decks follow
CONTACT, CONTACT_END = 0x17DFF1C, 0x17DFF3C   # the magnet pieces AI group follows
BANLIST, BANLIST_END = 0x17F2D94, 0x17F2F8C
RELATED = 0x17EDE50   # tables A, B, C, D back to back; D ends at 0x17EF8AC
RELATED_END = 0x17EF8AC
EFFECTS, EFFECTS_END = 0x17D9BEC, 0x17DFE78   # union_partners follows
EFFECT = struct.Struct('<7I')
PASSWORDS, PASSWORDS_END = 0x17F3594, 0x17F37EC
FIELD_BONUS, FIELD_FIRST, FIELD_CARDS, RACE_SLOTS = 0x17D621C, 0x10F0, 6, 24
NO_FLAGS = 0xFFFFFFFF
# the four optional callbacks after handler and flags, by role (see the docstring)
HOOKS = ('can_target', 'condition', 'cost', 'select_target')
ELF = os.path.join(paths.ROOT, 'tmp', 'rebuilt.elf')
REL = struct.Struct('<7I')
UPKEEP_KINDS = ['lp', 'tribute', 'counters']
STAT = struct.Struct('<H8s8sH')
# related_cards kinds by number (enum RelatedCardsKind, structs/RelatedCards.h)
RELATED_KINDS = {1: 'fusion_lineage', 2: 'ritual', 3: 'requirement', 4: 'reference', 5: 'partner', 6: 'any_of'}

# a card with this trait and no other handler has this one
TRAIT_HANDLERS = {'burn': 'EffectBurn', 'gain_lp': 'EffectGainLp'}


def _trait_handler(card):
    return next((h for trait, h in TRAIT_HANDLERS.items() if trait in card.get('traits', {})), None)


def effect_of(card) -> dict | None:
    """The card's "effect" as a dict with its handler (null: none), which a trait may give."""
    e = card.get('effect', {})
    e = dict(e) if isinstance(e, dict) else {'handler': e}
    if 'handler' not in e and (handler := _trait_handler(card)):
        e['handler'] = handler
    assert not e or 'handler' in e, f"{card['ordinal']}: effect without a handler"
    return e or None


def drop_trait_handler(card) -> None:
    """Leaves out of a card's "effect" the handler that effect_of gives it anyway."""
    e = effect_of(card)
    if e and e['handler'] == _trait_handler(card):
        del e['handler']
        if e:
            card['effect'] = e
        else:
            del card['effect']


def _names() -> tuple[dict, dict]:
    from gxda.events import enums   # card_ordinal slugs (needs card.json)
    return enums()['card_ordinal']


def _races() -> list:
    from gxda.types import Types
    return Types().coded_races()


def _slug(fwd: dict, v: int) -> str:
    return fwd.get(v, f'ord_{v}')


def _ordinal(back: dict, n: str) -> int:
    return int(n[4:]) if n.startswith('ord_') else back[n]


def _code_names():
    """Function namer from the last build: Thumb address -> label / label+0xN / F_<ADDR>."""
    syms = []
    if os.path.exists(ELF):
        for line in subprocess.run(['arm-none-eabi-nm', '-n', ELF], capture_output=True, text=True).stdout.splitlines():
            v, t, n = line.split()
            if t in 'tT' and not n.startswith('.'):
                syms.append((int(v, 16), n))
    keys = [a for a, _ in syms]

    def name(w):
        if not w:
            return None
        a = w & ~1
        i = bisect.bisect_right(keys, a) - 1
        if i < 0 or a - keys[i] >= 0x4000:
            return f'F_{a:08X}'
        return syms[i][1] + (f'+0x{a - keys[i]:X}' if a != keys[i] else '')
    return name


def _labels() -> set:
    """Labels the sources define (function and data sources, C function names)."""
    out = set()
    for d, pat in ((paths.ASM_DIR, r'^([A-Za-z_]\w*):'), (os.path.join(paths.SRC_DIR, 'c'), r'^\w[\w\s\*]*?\b(\w+)\s*\(')):
        for root, _, files in os.walk(d):
            for f in files:
                if f.endswith(('.S', '.c', '.inc')):
                    out.update(re.findall(pat, open(os.path.join(root, f), encoding='utf-8', errors='replace').read(), re.M))
    return out


def _code_word(n, labels: set) -> str:
    if n is None:
        return '0'
    base, _, off = n.partition('+')
    if base not in labels and re.fullmatch(r'F_[0-9A-F]{8}', base):
        return f'0x{int(base[2:], 16) + (int(off, 16) if off else 0) + 1:08X}'
    return f'{n}+1'


FUSION_SHAPES = ('up to 3 cards: ["a", "b"]; any monsters of one kind: [{"race": "Dragon", "count": 5}]; '
                 'or a card and a monster of a kind: ["a", {"race": "Warrior"}]')


def fusion_materials(card: dict) -> tuple[list, list]:
    """The cards and the kinds ({"race", "count"}) a Fusion Monster is made from."""
    mats = card.get('fusion') or card.get('contact_fusion') or []
    return [m for m in mats if isinstance(m, str)], [m for m in mats if not isinstance(m, str)]


def material_count(card: dict) -> int:
    named, kinds = fusion_materials(card)
    return len(named) + sum(k.get('count', 1) for k in kinds)


def generic_fusion(card: dict) -> tuple | None:
    """Which case of MatchFusionMaterial a card's `fusion` needs: None (only cards, the table does it),
    ('one_kind', race key, count) or ('card_and_kind', card slug, race key). ValueError for any other shape."""
    named, kinds = fusion_materials(card)
    races = {r['en']: r['key'] for r in _races()}
    known = all(isinstance(k, dict) and 'race' in k and set(k) <= {'race', 'count'} and k['race'] in races
                and type(k.get('count', 1)) is int and k.get('count', 1) >= 1 for k in kinds)
    if known and not kinds and len(named) <= 3:
        return None
    # the record's material count has 3 bits
    if known and len(kinds) == 1 and not named and 2 <= material_count(card) <= 7:
        return 'one_kind', races[kinds[0]['race']], material_count(card)
    if known and len(kinds) == len(named) == 1 and kinds[0].get('count', 1) == 1:
        return 'card_and_kind', named[0], races[kinds[0]['race']]
    raise ValueError(f'{card.get("name", card["ordinal"])}: the code has no case for these Fusion Materials: '
                     f'{json.dumps(card.get("fusion"))}; it knows {FUSION_SHAPES}')


def restore_fusion_kinds(cards: list, old: list) -> None:
    """The ROM's table has only the count of the materials that are no given cards: take their kinds from `old`."""
    by = {c['ordinal']: c for c in old}
    for c in cards:
        o = by.get(c['ordinal'], {})
        if 'fusion' in c and 'fusion' in o and (fusion_materials(c)[0], material_count(c)) == (
                fusion_materials(o)[0], material_count(o)):
            c['fusion'] = o['fusion']


def fusion_lineage(card: dict, by: dict, back: dict) -> list:
    """Ordinals of everything a Fusion Monster is made from: its materials,
    theirs in turn (repeats kept) and the Ritual Spell of a ritual material.
    `by`: ordinal -> card."""
    out = []
    for m in fusion_materials(card)[0]:
        o = _ordinal(back, m)
        c = by.get(o, {})
        out.append(o)
        if 'ritual_spell' in c:
            out.append(_ordinal(back, c['ritual_spell']))
        out += fusion_lineage(c, by, back)
    return sorted(out)


def _is_fusion(c: dict) -> bool:
    return c.get('stats', {}).get('category') == 'Fusion'


def related_tables(every: list, back: dict) -> list:
    """[(label, records)] of the four related_cards tables; `every`: all cards
    by ordinal."""
    from gxda.archetypes import Archetypes
    by = {c['ordinal']: c for c in every}
    real = [c for c in every if 'name' in c]
    groups = Archetypes(real)
    number = {n: k for k, n in RELATED_KINDS.items()}
    spells = {}
    for c in every:
        if 'ritual_spell' in c:
            spells.setdefault(_ordinal(back, c['ritual_spell']), []).append(c['ordinal'])

    def members(r):
        if 'archetype' in r:
            return groups.real_members(r['archetype'])
        if 'same_name' in r:
            k = by[_ordinal(back, r['same_name'])]['same_name_group']
            return [c['ordinal'] for c in real if c.get('same_name_group') == k]
        return sorted(_ordinal(back, x) for x in r['cards'])

    def records(fusion):
        for c in every:
            if _is_fusion(c) != fusion:
                continue
            if 'related_cards' in c:
                r = c['related_cards']
                yield _related(c['ordinal'], number[r['kind']], members(r))
            elif fusion and (cs := fusion_lineage(c, by, back)):
                yield _related(c['ordinal'], number['fusion_lineage'], cs)

    ritual = number['ritual']
    return [
        ('related_cards_ritual_spells', [_related(s, ritual, ms) for s, ms in sorted(spells.items())]),
        ('related_cards_ritual_monsters', [_related(c['ordinal'], ritual, [_ordinal(back, c['ritual_spell'])])
                                           for c in every if 'ritual_spell' in c]),
        ('related_cards_fusions', list(records(True))),
        ('related_cards_other', list(records(False))),
    ]


def _same_name_groups() -> list:
    """The groups of the same_name_cards table, each a sorted ordinal list."""
    raw = list(struct.iter_unpack('<HH', rom.read(SAME_NAME, STAT_TEXT - SAME_NAME)))
    i, out = 0, []
    while i < len(raw):
        g = sorted([raw[i][0]] + [b for x, b in raw[i:i + 64] if x == raw[i][0]])
        n = len(g) * (len(g) - 1)
        assert _pairs(g) == raw[i:i + n], f'0x{SAME_NAME + 4 * i:X}'
        out.append(g)
        i += n
    return out


def extract(cards: list) -> list:
    """Add the properties to `cards` (card.json entries); returns the cut
    cards list."""
    from gxda.archetypes import Archetypes
    fwd, back = _names()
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
        entry(result)['fusion'] = mats + ([{'count': count - len(mats)}] if count > len(mats) else [])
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
    same_name = _same_name_groups()
    archetypes = Archetypes(cards)
    refs = {tuple(o for o in g if o in by): {'same_name': _slug(fwd, min(o for o in g if o in by))} for g in same_name}
    refs |= {tuple(archetypes.real_members(k)): {'archetype': k} for k in archetypes.keys()}
    for w0, *cs in REL.iter_unpack(rom.read(RELATED, RELATED_END - RELATED)):
        kind, c, n = RELATED_KINDS[w0 & 15], w0 >> 4 & 0xFFFF, w0 >> 20
        assert not any(cs[n:]), hex(c)
        cs = cs[:n]
        if kind == 'ritual' or kind == 'fusion_lineage' and cs == fusion_lineage(entry(c), by, back):
            continue
        ref = refs.get(tuple(cs)) if kind == 'any_of' else None
        entry(c)['related_cards'] = {'kind': kind, **(ref or {'cards': [_slug(fwd, x) for x in cs]})}
    code = _code_names()
    for c, handler, flags, *hooks in EFFECT.iter_unpack(rom.read(EFFECTS, EFFECTS_END - EFFECTS)):
        e = {'handler': code(handler)}
        if flags != NO_FLAGS:
            e['flags'] = flags
        e.update({k: code(h) for k, h in zip(HOOKS, hooks) if h})
        entry(c)['effect'] = e['handler'] if len(e) == 1 else e
    for flags, c, dp in struct.iter_unpack('<HHI', rom.read(PASSWORDS, PASSWORDS_END - PASSWORDS)):
        assert flags in (0, 1) and not (flags and dp), c
        entry(c).update({'password_blocked': True} if flags else {'password_cost': dp})
    race = {r['code']: r['key'] for r in _races()}
    bonus = struct.unpack(f'<{FIELD_CARDS * RACE_SLOTS}h', rom.read(FIELD_BONUS, 2 * FIELD_CARDS * RACE_SLOTS))
    for k in range(FIELD_CARDS):
        row = bonus[k * RACE_SLOTS:(k + 1) * RACE_SLOTS]
        entry(FIELD_FIRST + k)['field_bonus'] = {race[i]: v for i, v in enumerate(row) if v}
    for k, g in enumerate(same_name):
        for o in g:
            entry(o)['same_name_group'] = k
    return [cut[o] for o in sorted(cut)]


def card_name(slug: str) -> str:
    """Assembler name of a card_ordinal slug: CARD_<SLUG>."""
    return 'CARD_' + slug.upper()


def card_enums(every: list) -> str:
    """`.equ CARD_<SLUG>, ordinal` for card.json and cut_cards.json, the names
    tools/name_literals.py --cards writes for card ids in the code."""
    fwd, _ = _names()
    lines = [asmout.header('format_card_tables.py')]
    lines += [f'.equ {card_name(_slug(fwd, c["ordinal"]))}, {c["ordinal"]}\n' for c in every]
    return ''.join(lines)


def card_ids_h(every: list) -> str:
    """The same CARD_<SLUG> ordinals for C: enum CardId (generated include/card_ids.h)."""
    fwd, _ = _names()
    lines = ['/* Generated by tools/format_card_tables.py -- do not edit manually */\n',
             '#ifndef CARD_IDS_H\n#define CARD_IDS_H\n\n',
             '/* the cards the player can own: numbers 1..CARD_COUNT (card number 0 is none) */\n',
             f'#define CARD_COUNT {len(cards.load())}\n\n',
             '/* the entries of ritual_table */\n',
             f'#define RITUAL_COUNT {sum("ritual_spell" in c for c in every)}\n\n', 'enum CardId\n{\n']
    lines += [f'    {card_name(_slug(fwd, c["ordinal"]))} = {c["ordinal"]},\n' for c in every]
    lines.append('\n'.join(['};', *cdata.sized_types('CardId')]) + '\n\n')
    mats = [c for c in every if c.get('stats', {}).get('type') == 'Field']
    lines += ['/* the field mat of each Field Spell (duel_field_designs, tools/duel_fields.py; 0 = none) */\n',
              '#define FIELD_MAT_CASES(mat) ' + ' '.join(
                  f'\\\n    case {card_name(_slug(fwd, c["ordinal"]))}: mat = {i}; break;' for i, c in enumerate(mats, 1)),
              '\n\n#endif\n']
    return ''.join(lines)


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
        return cdata.CData().label(label)

    def wa(label):
        return asmout.Writer().raw(asmout.header('format_card_tables.py')).label(label)
    fus, rit, upk, stx = w('fusion_table'), w('ritual_table'), w('upkeep_costs'), w('card_stat_text')
    uni, bank, con, ban = w('union_partners'), w('banish_costs'), w('ai_group_dragon_cannon_materials'), w('banlist')
    eff, labels, pw = w('card_effect_table'), _labels(), w('password_costs')
    eff_exprs, eff_externs = [], set()

    def _eff_word(word: str) -> str:
        if word.startswith('0x') or word.isdigit():
            return word
        base, _, off = word.partition('+')
        eff_externs.add(base)
        return f'(u32){base}' + (f' + {off}' if off else '')
    field = [c for c in every if 'field_bonus' in c]
    assert [c['ordinal'] for c in field] == list(range(FIELD_FIRST, FIELD_FIRST + len(field)))
    code = {r['key']: r['code'] for r in _races()}
    fb = cdata.CData().label('field_bonuses')
    for c in field:
        row = [0] * RACE_SLOTS
        for k, v in c['field_bonus'].items():
            row[code[k]] = v
        fb.hwords([v & 0xFFFF for v in row])
    for c in every:
        o = c['ordinal']
        if 'fusion' in c:
            generic_fusion(c)
            mats = [_ordinal(back, m) for m in fusion_materials(c)[0]]
            fus.hwords([o, material_count(c)]).words((mats + [0, 0, 0])[:3])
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
        if e := effect_of(c):
            assert set(e) <= {'handler', 'flags', *HOOKS}, o
            hooks = [e.get(k) for k in HOOKS]
            row = [str(o), _code_word(e['handler'], labels),
                   f'0x{e.get("flags", NO_FLAGS):08X}'] + [_code_word(h, labels) for h in hooks]
            eff_exprs.extend(_eff_word(x) for x in row)
        if 'password_cost' in c or c.get('password_blocked'):
            pw.hwords([1 if c.get('password_blocked') else 0, o]).words([c.get('password_cost', 0)])
        if 'ai' in c:
            bank.hwords([o, c['ai']['param_a'], c['ai']['param_b'], 0])
        if 'stat_text' in c:
            t = c['stat_text']
            stx.bytes(STAT.pack(o, t['atk'].encode('ascii'), t['def'].encode('ascii'), 0))
    eff.expr_words(eff_exprs, eff_externs)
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
    rel = cdata.CData()
    for label, recs in related_tables(every, back):
        rel.label(label)
        for r in recs:
            rel.bytes(r)
    out = {}
    for name, cd in (('related_cards', rel), ('fusions', fus), ('rituals', rit),
                     ('upkeep_costs', upk), ('card_stat_text', stx),
                     ('same_name_cards', same), ('union_partners', uni),
                     ('banish_costs', bank), ('contact_fusions', con),
                     ('banlist', ban), ('password_costs', pw), ('field_bonus', fb),
                     ('card_effects', eff)):
        out[f'c_src/{name}.c'] = cd.render('format_card_tables.py')
    out['card_enums.inc'] = card_enums(every)
    out['include/card_ids.h'] = card_ids_h(every)
    return out
