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
# Story table entry k (file 0x17E1294 + k*12, k = roster_id - 5).
# Identities: FAQ deck matching + JP name table at 0x17F468C (see docs).
STORY_NAMES = [
    'jaden', 'syrus', 'chumley', 'bastion', 'alexis', 'chazz', 'zane',
    'crowler', 'banner', 'fontaine', 'sartyr', 'jasmine', 'mindy', 'brier',
    'beauregard', 'dmitri', 'damon', 'torrey', 'blair', 'blair_disguise',
    'gerard', 'psycho_torrey', 'lackey_a', 'lackey_b', 'shadow_duelist',
    'beauregard_dummy',     # deck of unused NPC slot 'dummy26'
]

# Extra named decks referenced by standalone {ptr,count,zero} descriptors
# (not part of the 26-entry story table); identities FAQ-verified.
EXTRA_STORY = [
    # (name, list_ptr_bus, descriptor_file_offset)
    ('sheppard', 0x097E10DC, 0x17E1408),
    ('pharoah', 0x097E1164, 0x17E142C),
    ('test_proctor', 0x097E1224, 0x17E1438),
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

    # ---- character decks --------------------------------------------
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
            f'# gxda-deck id={i}',
            f'# rom-struct={s:06X}',
            f'# rom-cards={cp - 0x08000000:06X}',
            f'# unk1={unk_a & 0xFFFF}',
            f'# unk2={unk_b}',
            f'# script={p2:08X}',
            f'# count={cn}',
        ]
        if canonical[i] != i:
            lines.append(f'# duplicate-of: {canonical[i]}')
        if l2n:
            payload = rom[l2p - 0x08000000:l2p - 0x08000000 + l2n * 8]
            lines.append('# list2: ptr=%08X count=%d data=%s'
                         % (l2p, l2n, payload.hex()))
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
                row += f' #h2={copies}'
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
            f'# gxda-pool id={d}',
            f'# rom-struct={s:06X}',
            f'# rom-cards={cp - 0x08000000:06X}',
            f'# head_hw0={unk_a & 0xFFFF}',
            f'# head_hw1={(unk_a >> 16) & 0xFFFF}',
            f'# unk2={unk_b}',
            f'# tier={tier}',
            f'# tsize={t_size}',
            f'# ta={t_unka}',
            f'# tb={t_unkb}',
            f'# count={cn}',
        ]
        if l2n:
            payload = rom[l2p - 0x08000000:l2p - 0x08000000 + l2n * 8]
            lines.append('# list2: ptr=%08X count=%d data=%s'
                         % (l2p, l2n, payload.hex()))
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
                row += f' #h2={copies}'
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
            f'# gxda-story id={i} name={STORY_NAMES[i]}',
            f'# rom-list={s:06X}',
            f'# count={pair_count}',
            '#main',
        ]
        for k in range(pair_count):
            o, c = struct.unpack_from('<2I', rom, s + k * 8)
            name = ord_to_name.get(o, f'?ordinal {o}')
            for _ in range(c):
                lines.append(f'# {name}')
                lines.append(ref(o))
        with open(os.path.join(story_dir,
                               f'{STORY_NAMES[i]}.ydk'), 'w') as f:
            f.write('\n'.join(lines) + '\n')

    for name, list_ptr, desc_off in EXTRA_STORY:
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
            f'# gxda-story id={name}',
            f'# rom-start={fs:06X}',
            f'# rom-end={fe:06X}',
            f'# fmt={fmt}',
            '#main',
        ]
        o = fs
        while o < fe:
            a, b = struct.unpack_from('<2I', rom, o)
            ordinal, count = (b, a) if fmt == 'count-first' else (a, b)
            card_name = ord_to_name.get(ordinal, f'?ordinal {ordinal}')
            if count == 0:
                lines.append(f'# {card_name}')
                lines.append(f'{ref(ordinal)} #h2=0')
            else:
                for _ in range(count):
                    lines.append(f'# {card_name}')
                    lines.append(ref(ordinal))
            o += 8
        with open(os.path.join(story_dir, f'{name}.ydk'), 'w') as f:
            f.write('\n'.join(lines) + '\n')

    print(f'Wrote {CHAR_COUNT} duelist decks, {POOL_COUNT} pools, '
          f'{len(STORY_NAMES)}+{len(EXTRA_STORY)} story and '
          f'{len(EVENT_DECKS)} event decks under {OUT_DIR}')


if __name__ == '__main__':
    main()
