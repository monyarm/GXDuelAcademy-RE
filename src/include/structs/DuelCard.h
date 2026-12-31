#ifndef DUEL_CARD_H
#define DUEL_CARD_H

#include "card_types.h"

/* Per-card flag ids for TestCardFlag / SetCardFlag / ClearCardFlag (stored in
   DuelCard.flags). The names record what the traced callers establish; flags
   whose exact rule is not pinned yet keep CARD_FLAG_UNK_<id> plus their evidence. */
enum CardFlag
{
    /* ActionSetSummonFlags sets this one and flags 2, 3, 15 and 16. It is kept until the card returns to the hand:
       a monster that must be summoned its own way can only be revived with it */
    CARD_FLAG_PROPERLY_SUMMONED = 1,
    CARD_FLAG_NORMAL_SUMMONED = 2,
    CARD_FLAG_SPECIAL_SUMMONED = 3,
    CARD_FLAG_UNK_4 = 4,          /* tested by CountEffectCandidates; cleared by PlaceCardAt */
    CARD_FLAG_UNK_5 = 5,          /* turn marker: cleared in ActionBeginTurn/ActionFinishTurn/TakeCardAway */
    CARD_FLAG_UNK_6 = 6,          /* turn marker: cleared in ActionBeginTurn/ActionFinishTurn/TakeCardAway */
    CARD_FLAG_POSITION_FIXED = 8, /* this turn: it was summoned or has changed its position */
    /* until the end of its next turn: Goblin Attack Force and the like, which defend after their attack */
    CARD_FLAG_POSITION_FIXED_AFTER_ATTACK = 9,
    CARD_FLAG_CAN_ATTACK =
        10, /* set by allow-attack cleanup (MarkMonsterCanAttack), cleared by MarkMonsterCannotAttack/ClearAllMonsterCanAttackFlags */
    CARD_FLAG_UNK_11 =
        11, /* tested/re-set in battle cleanup InitializeBattleAttackFlags; Minor Goblin Official */
    CARD_FLAG_CANNOT_ATTACK =
        12, /* set by MarkMonsterCannotAttack/ActionPlaceToken, cleared by allow-attack cleanup */
    CARD_FLAG_ATTACK_DECLARED = 13,      /* and what it costs is paid */
    CARD_FLAG_ONCE_PER_TURN_EFFECT = 14, /* still to be used this turn (ResetOncePerTurnFlags) */
    CARD_FLAG_REVIVED_BY_MONSTER_REBORN = 15,
    CARD_FLAG_SUMMONED_FROM_GRAVEYARD = 16,
    /* the same for flipping itself face-down, a Union Monster's equipping, and a second effect
       (Black Luster Soldier - Envoy of the Beginning, Element Dragon) */
    CARD_FLAG_ONCE_PER_TURN_EFFECT_2 = 19,
    CARD_FLAG_CONTROL_RETURNS = 21, /* at the end of the turn (Change of Heart) */
    CARD_FLAG_UNK_22 = 22, /* cleared for all monsters in battle action 94 (InitializeBattleAttackFlags) */
    CARD_FLAG_NO_ATTACK_UNTIL_NEXT_TURN_ENDS = 24, /* ActionFinishTurn makes it flag 25 */
    CARD_FLAG_NO_ATTACK_THIS_TURN = 25,
    CARD_FLAG_ATTACKS_MONSTER = 27,      /* Steamroid, during the battle: its ATK is higher */
    CARD_FLAG_IS_ATTACKED = 28,          /* Steamroid, during the battle: its ATK is lower */
    CARD_FLAG_TAKEN_BY_GRAVEROBBER = 29, /* cut card 4985; the player who plays it loses 2000 LP */
    /* a face-down Spell or Trap that may be activated: at once if it is a Spell but not a Quick-Play one,
       else from the end of the turn it was set in */
    CARD_FLAG_SET_CARD_READY = 30,
    CARD_FLAG_NEGATED = 31,   /* by Jinzo, Imperial Order, Royal Decree, Spell Canceller (action 79) */
    CARD_FLAG_ACTIVATED = 32, /* face-up and its activation is over, so its lasting effect applies */
    CARD_FLAG_IN_CHAIN = 33,  /* from the time its effect joins the chain until its link ends */
};
typedef enum CardFlag CardFlag16 __attribute__((mode(HI)));

/* One card of a duelist, Duelist[loc >> 7].cards[loc & 0x7F] for a card-location byte loc
   (0xFF = none). The stats start as the card's card_stats word (ResetCardStats) and hold the
   current values after effects (RefreshCardStats rewrites them from GetCurrentStats's computed record). */
struct DuelCard
{
    u16 card:15;
    u16 unused_0_15:1;
    u16 activated_order; /* UpdateNegatedCards sorts by it; no code found that sets it */
    s32 atk;
    s32 def;
    Type16 race:5;
    enum Attribute attribute:3;
    u8 level:4;
    /* bit 7 owner, bits 0..6 zone (0 monster, 5 spell/trap, 10 field, 11 fusion deck, 12 deck,
       13 graveyard, 14 removed, 15 hand). A u16 field across a halfword: old_agbcc computes in the
       declared type's mode, and the original masks this in 16 bits; packed for the modern gcc that writes the offsets */
    u16 zone:8 __attribute__((packed));
    u16 zone_index:8;
    u8 face_up:1;
    u8 defense_position:1;
    /* turns left until the card is destroyed (0: no limit); action 81 sets it, EffectDestroyAtEndPhase starts
       it at 5. It crosses into the next word: packed for the modern gcc that writes the offsets */
    u16 lifetime:4 __attribute__((packed));
    u8 attack_lock_turns:3; /* turns left unable to attack (Harpie Lady 3) */
    u32 battled_with:12;    /* the location of the card it battled last; action 96 sets it for both */
    u32 unused_12_1:15;
    u16 effect_value; /* per-card effect memory: Homunculus's chosen attribute, 0xFFFF for Copycat */
    u8 turn_counter;
    u8 spell_counters;
    u16 link_target:8; /* card-location byte this card is linked to, 0xFF none (UnlinkCard) */
    u8 link_kind;      /* 1..15, the kind of that link (some readers mask it with 15) */
    u8 linked_by_count:4;
    u8 unused_1A_4:4;
    u8 unused_1B;
    u16 linked_by[16]; /* cards linked to this one: card-location byte | kind << 8 (BreakCardLinks) */
    u32 flags[5];
};
ASSERT_SIZE(DuelCard, 0x50);

#endif
