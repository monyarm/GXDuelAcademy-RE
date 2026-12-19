#ifndef DUEL_CARD_H
#define DUEL_CARD_H

/* One card of a duelist, Duelist[loc >> 7].cards[loc & 0x7F] for a card-location byte loc
   (0xFF = none). The stats start as the card's card_stats word (ResetCardStats) and hold the
   current values after effects (RefreshCardStats rewrites them from F_08012460's computed record).
   Fields unk_<offset>[_<bit>] until named. */
struct DuelCard
{
    u16 card:15;            /* card number (card_number_to_id / card_stats index) */
    u16 unk_0_15:1;
    u8 unk_2[0x2];
    s32 atk;
    s32 def;
    u32 race:5;             /* races.csv code (21 trap, 22 spell) */
    u32 attribute:3;        /* attributes.csv code */
    u32 level:4;
    u32 zone:8;             /* bit 7 owner, bits 0..6 zone (0 monster, 5 spell/trap, 10 field, 11 fusion deck, 12 deck, 13 graveyard, 14 removed, 15 hand) */
    u32 zone_index:8;       /* index within the zone */
    u32 face_up:1;
    u32 defense_position:1;
    u32 unk_C_30:2;
    u8 unk_10_0:2;          /* written with unk_C_30 as one 4-bit counter (_F_0801C8BC; EffectDestroyAtEndPhase) */
    u8 unk_10_2:3;          /* _F_0801C92C writes, _F_0801D7DC / _F_0801FC5C read */
    u8 unk_10_5:3;
    u8 unk_11[0x3];
    u16 effect_value;       /* per-card effect memory: Homunculus's chosen attribute, 0xFFFF for Copycat (_F_0800FA38) */
    u8 turn_counter;        /* turns on the field (EffectWaveMotionCannon, Destiny Board) */
    u8 spell_counters;      /* ConditionThreeSpellCounters, CostRemoveSpellCounters */
    u8 link_target;         /* card-location byte this card is linked to, 0xFF none (_F_0800EAC4) */
    u8 link_kind:4;         /* 1..15, the kind of that link */
    u8 unk_19_4:4;
    u8 linked_by_count:4;   /* entries in linked_by */
    u8 unk_1A_4:4;
    u8 unk_1B;
    u16 linked_by[16];      /* cards linked to this one: card-location byte | kind << 8 (_F_0800ED68) */
    u32 unk_3C[5];          /* flag bitset: TestCardFlag test, SetCardFlag set, ClearCardFlag clear */
}; /* size 0x50 */

#endif
