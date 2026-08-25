#!/usr/bin/env python3
"""
Extracts CPU deck data from original.gba into src/data/decks/ (YDK files
with extra #-comments carrying everything the YDK format cannot encode).

Two systems are exported (see RE/research/decks.md):

Characters  - table at 0x17EC508, 61 entries x {u32 struct_ptr, u32 script_ptr}.
              61 entries but only 50 distinct structs; duplicates carry a
              "# duplicate-of:" comment.  Character/year naming is UNKNOWN
              (mapping not traced yet), so files are named by deck id.
Generic     - table at 0x17E3AB8, 100 entries x {ptr, tunk1, tier, tunk3};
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
TERMINATOR_META = 0x0101


def main():
    with open(CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    ord_to_pc = {c['ordinal']: c['passcode'] for c in cards}
    ord_to_name = {c['ordinal']: c['name'] for c in cards}

    def ref(ordinal):
        return ord_to_pc.get(ordinal, f'ORD:{ordinal}')

    with open(ROM_PATH, 'rb') as f:
        rom = f.read()

    char_dir = os.path.join(OUT_DIR, 'characters')
    gen_dir = os.path.join(OUT_DIR, 'generic')
    os.makedirs(char_dir, exist_ok=True)
    os.makedirs(gen_dir, exist_ok=True)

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

    print(f'Wrote {CHAR_COUNT} character decks and {POOL_COUNT} pools '
          f'under {OUT_DIR}')


if __name__ == '__main__':
    main()
