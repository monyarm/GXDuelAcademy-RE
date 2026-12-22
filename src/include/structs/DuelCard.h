#ifndef DUEL_CARD_H
#define DUEL_CARD_H

/* Per-card flag ids for TestCardFlag / SetCardFlag / ClearCardFlag (stored in
   DuelCard.flags). The names record what the traced callers establish; flags
   whose exact rule is not pinned yet keep CARD_FLAG_UNK_<id> plus their evidence. */
enum CardFlag
{
    CARD_FLAG_SPECIAL_SUMMON_BIT_0 = 1, /* F_0801CD44: action-71 special-summon param bit 0 */
    CARD_FLAG_SPECIAL_SUMMON_BIT_1 = 2, /* action-71 param bit 1 */
    CARD_FLAG_SPECIAL_SUMMON_BIT_2 = 3, /* action-71 param bit 2 */
    CARD_FLAG_UNK_4 = 4,                /* tested by CountEffectCandidates; cleared by F_0800E38C */
    CARD_FLAG_UNK_5 = 5,                /* turn marker: cleared in F_0801D4F4/F_0801D7DC/F_0800F26C */
    CARD_FLAG_UNK_6 = 6,                /* turn marker: cleared in F_0801D4F4/F_0801D7DC/F_0800F26C */
    CARD_FLAG_SUMMONED_THIS_TURN = 8,   /* set by action 33/71 placement, cleared at turn start */
    CARD_FLAG_UNK_9 = 9,                /* cleared with flag 8 and by F_0800F26C; tested by F_08015A90 */
    CARD_FLAG_CAN_ATTACK =
        10, /* set by allow-attack cleanup (MarkMonsterCanAttack), cleared by MarkMonsterCannotAttack/ClearAllMonsterCanAttackFlags */
    CARD_FLAG_UNK_11 =
        11, /* tested/re-set in battle cleanup InitializeBattleAttackFlags; Minor Goblin Official */
    CARD_FLAG_CANNOT_ATTACK =
        12,                /* set by MarkMonsterCannotAttack/F_0801CE1C, cleared by allow-attack cleanup */
    CARD_FLAG_UNK_13 = 13, /* attack-rule predicate CanMonsterAttack; cleared by MarkMonsterCanAttack */
    CARD_FLAG_ONCE_PER_TURN_EFFECT =
        14, /* ConditionOncePerTurn; set by F_0801D32C lists, cleared by action 60 */
    CARD_FLAG_SPECIAL_SUMMON_BIT_3 = 15, /* action-71 special-summon param bit 3 */
    CARD_FLAG_SPECIAL_SUMMON_BIT_4 = 16, /* action-71 special-summon param bit 4 */
    CARD_FLAG_UNK_19 = 19,               /* per-turn marker set by F_0801D32C; ConditionTurnFaceDown */
    CARD_FLAG_UNK_21 = 21,               /* tested by F_08065BF8; cleared by leave-field cleanup */
    CARD_FLAG_UNK_22 = 22, /* cleared for all monsters in battle action 94 (InitializeBattleAttackFlags) */
    CARD_FLAG_UNK_24 = 24, /* F_0801D7DC turns flag 24 into flag 25 at end phase */
    CARD_FLAG_UNK_25 = 25, /* set from flag 24 at end phase; cleared by F_0801D7DC */
    CARD_FLAG_UNK_27 = 27, /* tested in stat refresh F_08012460 */
    CARD_FLAG_UNK_28 = 28, /* tested in stat refresh F_08012460 */
    CARD_FLAG_UNK_29 = 29, /* tested by F_0807414C */
    CARD_FLAG_FACE_UP_SPELL_TRAP = 30, /* set on face-up S/T by F_0801D4F4 placement/turn start */
    CARD_FLAG_UNK_31 = 31, /* active/filter marker: action 79, filter helpers; cleared by leave-field */
    CARD_FLAG_UNK_32 = 32, /* S/T placement/filter marker; set beside flag 30 by F_08007F58/F_0807A0AC */
    CARD_FLAG_UNK_33 = 33, /* filter marker tested by F_08015E78/F_08023D6C/F_08031540 */
};

/* One card of a duelist, Duelist[loc >> 7].cards[loc & 0x7F] for a card-location byte loc
   (0xFF = none). The stats start as the card's card_stats word (ResetCardStats) and hold the
   current values after effects (RefreshCardStats rewrites them from F_08012460's computed record).
   Fields unk_<offset>[_<bit>] until named. */
struct DuelCard
{
    u16 card:15; /* card number (card_number_to_id / card_stats index) */
    u16 unk_0_15:1;
    u8 unk_2[2];
    s32 atk;
    s32 def;
    u32 race:5;      /* races.csv code (21 trap, 22 spell) */
    u32 attribute:3; /* attributes.csv code */
    u32 level:4;
    /* bit 7 owner, bits 0..6 zone (0 monster, 5 spell/trap, 10 field, 11 fusion deck, 12 deck,
       13 graveyard, 14 removed, 15 hand). A u16 field across a halfword: old_agbcc computes in the
       declared type's mode, and the original masks this in 16 bits; packed for the modern gcc that writes the offsets */
    u16 zone:8 __attribute__((packed));
    u32 zone_index:8; /* index within the zone */
    u32 face_up:1;
    u32 defense_position:1;
    u32 unk_C_30:2;
    u8 unk_10_0:2; /* written with unk_C_30 as one 4-bit counter (_F_0801C8BC; EffectDestroyAtEndPhase) */
    u8 unk_10_2:3; /* _F_0801C92C writes, _F_0801D7DC / CanMonsterAttack read */
    u8 unk_10_5:3;
    u8 unk_11[3];
    u16 effect_value; /* per-card effect memory: Homunculus's chosen attribute, 0xFFFF for Copycat (_F_0800FA38) */
    u8 turn_counter;   /* turns on the field (EffectWaveMotionCannon, Destiny Board) */
    u8 spell_counters; /* ConditionThreeSpellCounters, CostRemoveSpellCounters */
    u8 link_target;    /* card-location byte this card is linked to, 0xFF none (_F_0800EAC4) */
    u8 link_kind:4;    /* 1..15, the kind of that link */
    u8 unk_19_4:4;
    u8 linked_by_count:4; /* entries in linked_by */
    u8 unk_1A_4:4;
    u8 unk_1B;
    u16 linked_by[16]; /* cards linked to this one: card-location byte | kind << 8 (_F_0800ED68) */
    u32 flags[5];      /* TestCardFlag / SetCardFlag / ClearCardFlag */
}; /* size 0x50 */

#endif
