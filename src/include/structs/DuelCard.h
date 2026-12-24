#ifndef DUEL_CARD_H
#define DUEL_CARD_H

#include "card_types.h"

/* Per-card flag ids for TestCardFlag / SetCardFlag / ClearCardFlag (stored in
   DuelCard.flags). The names record what the traced callers establish; flags
   whose exact rule is not pinned yet keep CARD_FLAG_UNK_<id> plus their evidence. */
enum CardFlag
{
    CARD_FLAG_SPECIAL_SUMMON_BIT_0 =
        1, /* ActionSetSpecialSummonFlags: action-71 special-summon param bit 0 */
    CARD_FLAG_SPECIAL_SUMMON_BIT_1 = 2, /* action-71 param bit 1 */
    CARD_FLAG_SPECIAL_SUMMON_BIT_2 = 3, /* action-71 param bit 2 */
    CARD_FLAG_UNK_4 = 4,                /* tested by CountEffectCandidates; cleared by F_0800E38C */
    CARD_FLAG_UNK_5 = 5, /* turn marker: cleared in ActionBeginTurn/ActionFinishTurn/F_0800F26C */
    CARD_FLAG_UNK_6 = 6, /* turn marker: cleared in ActionBeginTurn/ActionFinishTurn/F_0800F26C */
    CARD_FLAG_SUMMONED_THIS_TURN = 8, /* set by action 33/71 placement, cleared at turn start */
    CARD_FLAG_UNK_9 = 9,              /* cleared with flag 8 and by F_0800F26C; tested by CanChangePosition */
    CARD_FLAG_CAN_ATTACK =
        10, /* set by allow-attack cleanup (MarkMonsterCanAttack), cleared by MarkMonsterCannotAttack/ClearAllMonsterCanAttackFlags */
    CARD_FLAG_UNK_11 =
        11, /* tested/re-set in battle cleanup InitializeBattleAttackFlags; Minor Goblin Official */
    CARD_FLAG_CANNOT_ATTACK =
        12,                /* set by MarkMonsterCannotAttack/F_0801CE1C, cleared by allow-attack cleanup */
    CARD_FLAG_UNK_13 = 13, /* attack-rule predicate CanMonsterAttack; cleared by MarkMonsterCanAttack */
    CARD_FLAG_ONCE_PER_TURN_EFFECT = 14, /* still to be used this turn (ResetOncePerTurnFlags) */
    CARD_FLAG_SPECIAL_SUMMON_BIT_3 = 15, /* action-71 special-summon param bit 3 */
    CARD_FLAG_SPECIAL_SUMMON_BIT_4 = 16, /* action-71 special-summon param bit 4 */
    /* the same for flipping itself face-down, a Union Monster's equipping, and a second effect
       (Black Luster Soldier - Envoy of the Beginning, Element Dragon) */
    CARD_FLAG_ONCE_PER_TURN_EFFECT_2 = 19,
    CARD_FLAG_UNK_21 = 21, /* tested by FinishTurn; cleared by leave-field cleanup */
    CARD_FLAG_UNK_22 = 22, /* cleared for all monsters in battle action 94 (InitializeBattleAttackFlags) */
    CARD_FLAG_UNK_24 = 24, /* ActionFinishTurn turns flag 24 into flag 25 at end phase */
    CARD_FLAG_UNK_25 = 25, /* set from flag 24 at end phase; cleared by ActionFinishTurn */
    CARD_FLAG_UNK_27 = 27, /* tested in stat refresh F_08012460 */
    CARD_FLAG_UNK_28 = 28, /* tested in stat refresh F_08012460 */
    CARD_FLAG_UNK_29 = 29, /* tested by F_0807414C */
    /* a face-down Spell or Trap that may be activated: at once if it is a Spell but not a Quick-Play one,
       else from the end of the turn it was set in */
    CARD_FLAG_SET_CARD_READY = 30,
    CARD_FLAG_NEGATED = 31,   /* by Jinzo, Imperial Order, Royal Decree, Spell Canceller (action 79) */
    CARD_FLAG_ACTIVATED = 32, /* face-up and its activation is over, so its lasting effect applies */
    CARD_FLAG_IN_CHAIN = 33,  /* from the time its effect joins the chain until its link ends */
};

/* One card of a duelist, Duelist[loc >> 7].cards[loc & 0x7F] for a card-location byte loc
   (0xFF = none). The stats start as the card's card_stats word (ResetCardStats) and hold the
   current values after effects (RefreshCardStats rewrites them from F_08012460's computed record). */
struct DuelCard
{
    u16 card:15;
    u16 unk_0_15:1;
    u8 unk_2[2];
    s32 atk;
    s32 def;
    enum Type race:5;
    enum Attribute attribute:3;
    u32 level:4;
    /* bit 7 owner, bits 0..6 zone (0 monster, 5 spell/trap, 10 field, 11 fusion deck, 12 deck,
       13 graveyard, 14 removed, 15 hand). A u16 field across a halfword: old_agbcc computes in the
       declared type's mode, and the original masks this in 16 bits; packed for the modern gcc that writes the offsets */
    u16 zone:8 __attribute__((packed));
    u16 zone_index:8;
    u32 face_up:1;
    u32 defense_position:1;
    /* turns left until the card is destroyed (0: no limit); action 81 sets it, EffectDestroyAtEndPhase starts
       it at 5. It crosses into the next word: packed for the modern gcc that writes the offsets */
    u16 lifetime:4 __attribute__((packed));
    u8 unk_10_2:3;
    u32 battled_with:12; /* the location of the card it battled last; action 96 sets it for both */
    u32 unk_12_1:15;
    u16 effect_value; /* per-card effect memory: Homunculus's chosen attribute, 0xFFFF for Copycat (_F_0800FA38) */
    u8 turn_counter;
    u8 spell_counters;
    u8 link_target; /* card-location byte this card is linked to, 0xFF none (UnlinkCard) */
    u8 link_kind;   /* 1..15, the kind of that link (some readers mask it with 15) */
    u8 linked_by_count:4;
    u8 unk_1A_4:4;
    u8 unk_1B;
    u16 linked_by[16]; /* cards linked to this one: card-location byte | kind << 8 (BreakCardLinks) */
    u32 flags[5];
};
ASSERT_SIZE(DuelCard, 0x50);

#endif
