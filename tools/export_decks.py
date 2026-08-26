#!/usr/bin/env python3
"""
Extracts CPU deck data from original.gba into src/data/decks/ (YDK files
with extra #-comments carrying everything the YDK format cannot encode).

Two systems are exported (see RE/research/decks.md):

Characters  - table at 0x17EC508, 61 entries x {u32 struct_ptr, u32 script_ptr}.
              NOT story decks (contents are mixed-theme candidate pools;
              purpose TBD - possibly rank-ladder/free-duel opponents).
              61 entries but only 50 distinct structs; duplicates carry a
              "# duplicate-of:" comment.  Files named by deck id.
Story       - table at 0x17E12A0, 26 entries x {u32 list_ptr; u32 pair_count;
              u32 zero} -> {u32 ordinal; u32 count} pairs at 0x17DFFA4+.
              These ARE the named character decks (FAQ-verified): Jaden,
              Syrus, Chumley, ...  Files named after the character.
Generic     - table at 0x17E3AB8, 100 entries x {ptr, size, tier, unkA, unkB};
              random-duel draw pools grouped in tiers 1..5.

Each deck struct (24 bytes): {u16 unk1; u16 unk1; u32 unk2;
                              u32 cards_ptr; u32 count;
                              u32 list2_ptr; u32 list2_count}
Card records (8 bytes): {u16 ordinal; u16 meta; u16 copies(usually 1);
                         u16 pad(0)}.  meta low byte = AI group tag,
high byte = slot_index*2 within the tag run (recomputed on import).
meta == 0x0101 marks a terminator record (only 7 decks, reason unknown).
"""

import json
import os
import struct

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROM_PATH = os.path.join(BASE, 'original.gba')
CARD_JSON = os.path.join(BASE, 'src', 'data', 'card.json')
OUT_DIR = os.path.join(BASE, 'src', 'data', 'decks')

CHAR_TABLE_OFF = 0x17EC508
CHAR_COUNT = 61
POOL_TABLE_OFF = 0x17E3AB8
POOL_COUNT = 100
STORY_TABLE_OFF = 0x17E12A0
TERMINATOR_META = 0x0101

# Story deck identities established by matching against the GameFAQs
# "Character Deck List FAQ" (see RE/research/decks.md).  Suffix _2 marks a
# second variant whose exact in-game trigger is not yet traced.
# Story table entry k sits at file 0x17E1294 + k*12, where k = id - 5 and
# id is the characters.json roster slot: the decks are stored in roster
# order, so file names come straight from each entry's EN name (generic
# name when the slot has none).  Extra decks are addressed the same way
# via their descriptor roster slots.
import re as _re


def _slug(text):
    return _re.sub(r'[^a-z0-9]+', '_', text.lower()).strip('_')


ROSTER_JSON = os.path.join(BASE, 'src', 'data', 'characters.json')
with open(ROSTER_JSON, encoding='utf-8') as _f:
    ROSTER = json.load(_f)
if isinstance(ROSTER, dict):
    ROSTER = ROSTER.get('characters', ROSTER)


_slug_counts = {}


def roster_slug(cid):
    idx = cid - 5
    en = ROSTER[idx].get('en') if 0 <= idx < len(ROSTER) else None
    slug = _slug(en) if en else f'unnamed{idx:02d}'
    n = _slug_counts.get(slug, 0)
    _slug_counts[slug] = n + 1
    return slug if n == 0 else f'{slug}_{n + 1}'


STORY_NAMES = [roster_slug(k + 5) for k in range(1, 27)]

EXTRA_STORY = [
    # (roster_id, list_ptr_bus, descriptor_file_offset)
    (36, 0x097E10DC, 0x17E1408),   # Sheppard
    (39, 0x097E1164, 0x17E142C),   # Pharaoh
    (40, 0x097E1224, 0x17E1438),   # Test Proctor
]

# Event duel decks inside the pre-union region, delimited by literal-pool
# pointers from setup code at file 0x57AC..0x5DF0.  Pair word order varies
# per deck ('ord-first' = {ordinal,count}, 'count-first' = {count,ordinal}).
# Theme-based names; exact in-game triggers TBD (see RE/research/decks.md).
EVENT_DECKS = [
    # (name, file_start, file_end, fmt)
    ('event_ojama', 0x17D7CEC, 0x17D7DBC, 'ord-first'),
    ('event_yugi', 0x17D7DBC, 0x17D7E94, 'ord-first'),
    ('event_exodia_board', 0x17D7E94, 0x17D8054, 'ord-first'),
]


def main():
    with open(CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    ord_to_pc = {c['ordinal']: c['passcode'] for c in cards}
    ord_to_name = {c['ordinal']: c['name'] for c in cards}

    def ref(ordinal):
        return ord_to_pc.get(ordinal, f'ORD:{ordinal}')

    with open(ROM_PATH, 'rb') as f:
        rom = f.read()

    char_dir = os.path.join(OUT_DIR, 'duelist')
    gen_dir = os.path.join(OUT_DIR, 'generic')
    story_dir = os.path.join(OUT_DIR, 'story')
    os.makedirs(char_dir, exist_ok=True)
    os.makedirs(gen_dir, exist_ok=True)
    os.makedirs(story_dir, exist_ok=True)

    # ---- duelist script blobs ----------------------------------------
    # Compute the free (unclaimed) ranges of the duelist/generic span so
    # each script blob can be bounded by the next script or region end.
    script_addrs = []
    for i in range(CHAR_COUNT):
        _p1, p2 = struct.unpack_from('<2I', rom, CHAR_TABLE_OFF + i * 8)
        script_addrs.append(p2 - 0x08000000)

    claimed = []
    for i in range(CHAR_COUNT):
        p1, _p2 = struct.unpack_from('<2I', rom, CHAR_TABLE_OFF + i * 8)
        st = p1 - 0x08000000
        cp2, cn2, l2p2, l2n2 = struct.unpack_from('<4I', rom, st + 8)
        claimed.append((st, st + 24))
        claimed.append((cp2 - 0x08000000, cp2 - 0x08000000 + cn2 * 8))
        if l2p2:
            claimed.append((l2p2 - 0x08000000,
                            l2p2 - 0x08000000 + max(l2n2, 1) * 8))
    for dd in range(POOL_COUNT):
        off2 = POOL_TABLE_OFF + dd * 20
        ptr2 = struct.unpack_from('<I', rom, off2)[0]
        st2 = ptr2 - 0x08000000
        cp3, cn3 = struct.unpack_from('<2I', rom, st2 + 8)
        claimed.append((st2, st2 + 24))
        claimed.append((cp3 - 0x08000000, cp3 - 0x08000000 + cn3 * 8))
    claimed.append((POOL_TABLE_OFF, POOL_TABLE_OFF + POOL_COUNT * 20))
    claimed.sort()

    def free_end(addr):
        """End of the unclaimed range containing addr."""
        for a, b in claimed:
            if b <= addr:
                continue
            if a <= addr < b:
                return addr         # inside a claimed block: no room
            return a                # next claimed block bounds the range
        return 0x17EC6F0

    script_bounds = {}
    sorted_scripts = sorted(set(script_addrs))
    for n, sa in enumerate(sorted_scripts):
        nxt = sorted_scripts[n + 1] if n + 1 < len(sorted_scripts) \
            else free_end(sa)
        script_bounds[sa] = min(nxt, free_end(sa))

    def script_dump(sa):
        blob = rom[sa:script_bounds[sa]]
        return ['# script=' + blob.hex()]

    # ---- character decks --------------------------------------------
    seen = {}
    for i in range(CHAR_COUNT):
        _pa, _pb = struct.unpack_from('<2I', rom, CHAR_TABLE_OFF + i * 8)
        seen[i] = _pb - 0x08000000
    struct_of = {}
    for i in range(CHAR_COUNT):
        p1, _p2 = struct.unpack_from('<2I', rom, CHAR_TABLE_OFF + i * 8)
        struct_of[i] = p1 - 0x08000000
    canonical = {}
    for i in range(CHAR_COUNT):
        s = struct_of[i]
        canonical[i] = min(j for j in range(CHAR_COUNT) if struct_of[j] == s)

    for i in range(CHAR_COUNT):
        p1, p2 = struct.unpack_from('<2I', rom, CHAR_TABLE_OFF + i * 8)
        s = p1 - 0x08000000
        w = struct.unpack_from('<6I', rom, s)
        unk_a, unk_b, cp, cn, l2p, l2n = w[0], w[1], w[2], w[3], w[4], w[5]
        assert cp - 0x08000000 < s or True
        lines = [
            f'# gxda-deck',
            f'# rom-struct={s:06X}',
            f'# rom-cards={cp - 0x08000000:06X}',
            f'# head_hw0={unk_a & 0xFFFF}',
            f'# head_hw1={(unk_a >> 16) & 0xFFFF}',
            f'# unk2={unk_b}',
            f'# rom-script={p2 - 0x08000000:06X}',
            f'# rom-script={p2 - 0x08000000:06X}',
        ]
        if canonical[i] != i:
            lines.append(f'# duplicate-of: {canonical[i]}')
        if l2p or l2n:
            lines.append(f'# rom-list2={l2p - 0x08000000:06X}')
            lines.append(f'# list2-count={l2n}')
            for k2 in range(l2n):
                hw = struct.unpack_from('<4H', rom,
                                        l2p - 0x08000000 + k2 * 8)
                lines.append('# ai-param: ' + ' '.join(f'{x:04X}' for x in hw))
        lines.extend(script_dump(seen[i]))
        lines.append('#main')

        cur_tag = None
        for k in range(cn):
            h0, meta, copies, pad = struct.unpack_from(
                '<4H', rom, cp - 0x08000000 + k * 8)
            assert pad == 0, (i, k, pad)
            if meta == TERMINATOR_META:
                lines.append(f'#terminator {ref(h0)}')
                continue
            tag = meta & 0xFF
            if tag != cur_tag:
                lines.append(f'#section {tag:02x}')
                cur_tag = tag
            name = ord_to_name.get(h0, f'?ordinal {h0}')
            lines.append(f'# {name}')
            row = f'{ref(h0)} #x={(meta >> 8) & 0xFF:02x}'
            if copies != 1:
                row += f' #alt={copies}'
            lines.append(row)

        with open(os.path.join(char_dir, f'{i:02d}.ydk'), 'w') as f:
            f.write('\n'.join(lines) + '\n')

    # ---- generic pools ----------------------------------------------
    for d in range(POOL_COUNT):
        off = POOL_TABLE_OFF + d * 20
        tw = struct.unpack_from('<5I', rom, off)
        ptr, t_size, tier, t_unka, t_unkb = tw
        s = ptr - 0x08000000
        w = struct.unpack_from('<6I', rom, s)
        unk_a, unk_b, cp, cn, l2p, l2n = w[0], w[1], w[2], w[3], w[4], w[5]
        lines = [
            f'# gxda-pool',
            f'# rom-struct={s:06X}',
            f'# rom-cards={cp - 0x08000000:06X}',
            f'# head_hw0={unk_a & 0xFFFF}',
            f'# head_hw1={(unk_a >> 16) & 0xFFFF}',
            f'# unk2={unk_b}',
            f'# rom-script={p2 - 0x08000000:06X}',
            f'# tsize={t_size}',
            f'# ta={t_unka}',
            f'# tb={t_unkb}',
        ]
        if l2p or l2n:
            lines.append(f'# rom-list2={l2p - 0x08000000:06X}')
            lines.append(f'# list2-count={l2n}')
            for k2 in range(l2n):
                hw = struct.unpack_from('<4H', rom,
                                        l2p - 0x08000000 + k2 * 8)
                lines.append('# ai-param: ' + ' '.join(f'{x:04X}' for x in hw))
        lines.append('#main')
        cur_tag = None
        for k in range(cn):
            h0, meta, copies, pad = struct.unpack_from(
                '<4H', rom, cp - 0x08000000 + k * 8)
            assert pad == 0, (d, k, pad)
            assert meta != TERMINATOR_META, (d, k)
            tag = meta & 0xFF
            if tag != cur_tag:
                lines.append(f'#section {tag:02x}')
                cur_tag = tag
            name = ord_to_name.get(h0, f'?ordinal {h0}')
            lines.append(f'# {name}')
            row = f'{ref(h0)} #x={(meta >> 8) & 0xFF:02x}'
            if copies != 1:
                row += f' #alt={copies}'
            lines.append(row)

        with open(os.path.join(gen_dir, f'tier{tier}_pool{d:02d}.ydk'),
                  'w') as f:
            f.write('\n'.join(lines) + '\n')

    # ---- story (named character) decks -------------------------------
    for i in range(len(STORY_NAMES)):
        off = STORY_TABLE_OFF + i * 12
        ptr, pair_count, zero = struct.unpack_from('<3I', rom, off)
        assert zero == 0, i
        s = ptr - 0x08000000
        lines = [
            f'# gxda-story',
            '#main',
        ]
        for k in range(pair_count):
            o, c = struct.unpack_from('<2I', rom, s + k * 8)
            name = ord_to_name.get(o, f'?ordinal {o}')
            lines.append(f'# {name}')
            token = ref(o)
            if c == 0:
                lines.append(f'{token} #alt=0')
            else:
                lines.extend([token] * c)
        with open(os.path.join(story_dir,
                               f'{STORY_NAMES[i]}.ydk'), 'w') as f:
            f.write('\n'.join(lines) + '\n')

    for cid, list_ptr, desc_off in EXTRA_STORY:
        name = roster_slug(cid)
        p, cnt, zero = struct.unpack_from('<3I', rom, desc_off)
        assert p == list_ptr and zero == 0, name
        s2 = p - 0x08000000
        lines = [
            f'# gxda-story id={name}',
            f'# rom-list={s2:06X}',
            f'# desc={desc_off:X}',
            f'# count={cnt}',
            '#main',
        ]
        for k in range(cnt):
            o, c = struct.unpack_from('<2I', rom, s2 + k * 8)
            card_name = ord_to_name.get(o, f'?ordinal {o}')
            for _ in range(c):
                lines.append(f'# {card_name}')
                lines.append(ref(o))
        with open(os.path.join(story_dir, f'{name}.ydk'), 'w') as f:
            f.write('\n'.join(lines) + '\n')

    for name, fs, fe, fmt in EVENT_DECKS:
        lines = [
            f'# gxda-story event={name}',
            '#main',
        ]
        o = fs
        while o < fe:
            ordinal, count = struct.unpack_from('<2I', rom, o)
            card_name = ord_to_name.get(ordinal, f'?ordinal {ordinal}')
            lines.append(f'# {card_name}')
            if count == 0:
                lines.append(f'{ref(ordinal)} #alt=0')
            else:
                lines.extend([ref(ordinal)] * count)
            o += 8
        with open(os.path.join(story_dir, f'{name}.ydk'), 'w') as f:
            f.write('\n'.join(lines) + '\n')

    # ---- special-card bank (0x17DFF44, 12 records) --------------------
    bank = []
    for k in range(12):
        o = 0x17DFF44 + k * 8
        h0, v, y, z = struct.unpack_from('<4H', rom, o)
        assert z == 0
        bank.append((h0, v, y))
    lines = ['// Special-card lookup bank at rom 0x17DFF44: 12 records',
             '// {card, param_a, param_b}.  Consumer scans all 12 entries',
             '// keyed by card ordinal and reads the two byte params.']
    import re as _re
    def _slug(t):
        return _re.sub(r'[^a-z0-9]+', '_', t.lower()).strip('_')
    body = {}
    for h0, v, y in bank:
        key = ord_to_name.get(h0, f'ORD:{h0}')
        body[f'{ref(h0)}'] = {'//': key, 'param_a': v, 'param_b': y}
    with open(os.path.join(OUT_DIR, '..', 'ai_groups',
                           'special_bank.jsonc'), 'w') as f_:
        f_.write('\n'.join(lines) + '\n' +
                 json.dumps(body, indent=1, ensure_ascii=False) + '\n')

    # ---- event-id table (0x17E4288, 272 pairs) ------------------------
    ids = []
    for k in range(0x880 // 8):
        eid, off = struct.unpack_from('<2I', rom, 0x17E4288 + k * 8)
        ids.append((eid, off))
    with open(os.path.join(OUT_DIR, 'event_ids.jsonc'), 'w') as f_:
        f_.write('// Event-id -> script-offset table at rom 0x17E4288.\n'
                 '// Offsets are relative to the first duelist script blob\n'
                 '// (rom 0x17E4B88).\n'
                 + json.dumps([[f'{e:04x}', f'{o:#x}'] for e, o in ids],
                              indent=0) + '\n')

    print(f'Wrote {CHAR_COUNT} duelist decks, {POOL_COUNT} pools, '
          f'{len(STORY_NAMES)}+{len(EXTRA_STORY)} story and '
          f'{len(EVENT_DECKS)} event decks under {OUT_DIR}')


if __name__ == '__main__':
    main()
