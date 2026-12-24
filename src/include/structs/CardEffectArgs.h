#ifndef CARD_EFFECT_ARGS_H
#define CARD_EFFECT_ARGS_H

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
} __attribute__((packed));

/* A link of the effect chain (EffectContext.chain), and what the card-effect dispatchers (EffectDispatchCondition/Execute) and the per-card
   handlers receive in r0.  Layout from the handlers' accesses
   (_F_0803B2F4 matches with it). */
struct CardEffectArgs
{
    u16 player:1;
    u16 location:8;  /* the effect card's player << 7 | index into Duelist.cards */
    u16 sub_event:4; /* trigger variant within the event (6 for Harpies' Hunting Ground and Fusion Gate;
                       SelectTargetEquip switches on 1..6; Granadora's 3/4) */
    enum CardEffectEvent event:6 __attribute__((packed));
    u8 negated:1; /* queued action 80 (NegateChainLink) sets it on the chain link that EffectNegateActivation
                     negates; its handler then does nothing */
    u8 unk_2_4:1; /* set beside `negated` when action 80 has a parameter */
    u8 unk_2_5:3;
    u8 unk_3;
    u16 event_value; /* event-dependent payload: location for DestroySummoned, LP amount for GainLpOnBattleDamage,
                  packed [player, slot] for Cut4657, or the first operand for the event's trigger */
    u16 event_value_2; /* second event-dependent payload: location for SasukeSamurai4 and MechaDogMarron */
    u8 target_count:4;
    u8 unk_8_4:4;
    u8 targets[8]; /* their locations */
    u8 unk_11_0:5;
    u8 unk_11_5:1;
    u8 unk_11_6:2;
    u8 unk_12[2];
    u16 unk_14;
    u8 unk_16[2];
};

/* the effects waiting to resolve, the last one first */
struct CardChain
{
    struct CardEffectArgs links[24];
    u8 unk_240_0:1;
    u8 length:7;
    u8 unk_241;
    u8 unk_242[2];
};

/* the player bit as the code tests it, through byte 0 */
#define CARD_EFFECT_ARGS_PLAYER(args) (((u8 *)(args))[0] & 1)
/* the same bit shifted out of byte 0; needed where old_agbcc must keep the ldrb/lsls/lsrs shape */
#define CARD_EFFECT_ARGS_PLAYER_SHIFT(args) ((u32)(((u8 *)(args))[0] << 31) >> 31)
/* sub_event as the code tests it, through byte 1 */
#define CARD_EFFECT_ARGS_SUB_EVENT_IS(args, v) ((0x1E & ((u8 *)(args))[1]) == (v) << 1)
/* ATTACK_DECLARED payload: the attacking monster's player in the low byte and its slot in the high byte */
#define CARD_EFFECT_ARGS_ATTACKER_PLAYER(args) ((args)->event_value & 0xFF)
#define CARD_EFFECT_ARGS_ATTACKER_SLOT(args)   ((args)->event_value >> 8)
#endif
