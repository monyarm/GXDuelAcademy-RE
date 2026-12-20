#ifndef CARD_EFFECT_ARGS_H
#define CARD_EFFECT_ARGS_H

/* The record the card-effect dispatchers (EffectDispatchCondition/Execute) and the per-card
   handlers receive in r0; DuelState+0x24 points at one.  Layout from the handlers' accesses
   (_F_0803B2F4 matches with it); fields unk_<offset>[_<bit>] until named. */
struct CardEffectArgs
{
    u16 player:1;
    u16 location:8;  /* the effect card's player << 7 | index into Duelist.cards */
    u16 sub_event:4; /* trigger variant within the event (6 for Harpies' Hunting Ground and Fusion Gate;
                       SelectTargetEquip switches on 1..6; Granadora's 3/4) */
    u16 unk_0_13:3;  /* the low bits of the event (CARD_EFFECT_ARGS_EVENT) */
    u8 unk_2;        /* bits 0..2: the high bits of the event; bit 3: negated (CARD_EFFECT_ARGS_NEGATED) */
    u8 unk_3;
    u16 unk_4;   /* event-dependent payload: location for DestroySummoned, LP amount for GainLpOnBattleDamage,
                  packed [player, slot] for Cut4657, or the first operand for the event's trigger */
    u16 unk_6;   /* second event-dependent payload: location for SasukeSamurai4 and MechaDogMarron */
    u8 unk_8;    /* bits 0..3: the number of targets chosen (CARD_EFFECT_ARGS_TARGET_COUNT) */
    u8 target;   /* the chosen target's location */
    u8 unk_A[2]; /* to 12 bytes: agbcc rounds struct sizes to 4 anyway (a ChainLink starts with one) */
};

/* What triggered an effect (the event field), labelled by the game itself (GetEffectEventName). The
   phases go without a prefix. */
enum CardEffectEvent
{
    DRAW_PHASE = 1,
    STANDBY_PHASE = 2,
    MAIN_PHASE_END = 3,
    BATTLE_PHASE_END = 4,
    END_PHASE = 5,
    CARD_EFFECT_EVENT_SUMMONED = 6,
    CARD_EFFECT_EVENT_FLIP_SUMMONED = 7,
    CARD_EFFECT_EVENT_SPECIAL_SUMMONED = 8,
    CARD_EFFECT_EVENT_MONSTER_SET = 9,
    CARD_EFFECT_EVENT_SPELL_TRAP_SET = 10,
    CARD_EFFECT_EVENT_POSITION_CHANGED = 11,
    CARD_EFFECT_EVENT_DESTROYED = 12,
    CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE = 13,
    CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD = 14,
    CARD_EFFECT_EVENT_EQUIPPED = 15,
    CARD_EFFECT_EVENT_ATTACK_DECLARED = 16,
    CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION = 17,
    CARD_EFFECT_EVENT_DAMAGE_STEP = 19,
    CARD_EFFECT_EVENT_BATTLE_DAMAGE = 20,
    CARD_EFFECT_EVENT_DAMAGE = 21,
};

/* The 6-bit event at bits 13..18 of the first word (enum CardEffectEvent) straddles the u16 and unk_2, so the code reads it by
   masking the whole word: */
#define CARD_EFFECT_ARGS_EVENT(args)        FIELD(*(u32 *)(args), 13, 6)
#define CARD_EFFECT_ARGS_EVENT_IS(args, ev) ((*(u32 *)(args) & (0x3F << 13)) == (ev) << 13)
/* the effect was negated (bit 3 of unk_2: queued action 80, NegateChainLink, sets it on the chain link
   that EffectNegateActivation negates); its handler then does nothing. The code masks the byte. */
#define CARD_EFFECT_ARGS_NEGATED(args) BIT((args)->unk_2, 3)
/* the number of targets chosen, as the code reads it (a mask of the byte) */
#define CARD_EFFECT_ARGS_TARGET_COUNT(args) ((args)->unk_8 & 15)
/* clear the low target-count nibble, as the flip-select handlers write it */
#define CARD_EFFECT_ARGS_CLEAR_TARGET_COUNT(args) ((args)->unk_8 = (s8)(args)->unk_8 & -0x10)
/* the player bit as the code tests it, through byte 0 */
#define CARD_EFFECT_ARGS_PLAYER(args) (((u8 *)(args))[0] & 1)
/* the same bit shifted out of byte 0; needed where old_agbcc must keep the ldrb/lsls/lsrs shape */
#define CARD_EFFECT_ARGS_PLAYER_SHIFT(args) ((u32)(((u8 *)(args))[0] << 31) >> 31)
/* sub_event as the code tests it, through byte 1 */
#define CARD_EFFECT_ARGS_SUB_EVENT_IS(args, v) ((0x1E & ((u8 *)(args))[1]) == (v) << 1)
/* ATTACK_DECLARED payload: the attacking monster's player in the low byte and its slot in the high byte */
#define CARD_EFFECT_ARGS_ATTACKER_PLAYER(args) ((args)->unk_4 & 0xFF)
#define CARD_EFFECT_ARGS_ATTACKER_SLOT(args)   ((args)->unk_4 >> 8)
/* sub_event and the event tested together (bits 9..18) */
#define CARD_EFFECT_ARGS_IS(args, sub_event, ev) \
    ((*(u32 *)(args) & (0x3FF << 9)) == ((ev) << 13 | (sub_event) << 9))

#endif
