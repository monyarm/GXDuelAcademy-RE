#ifndef CARD_EFFECT_ARGS_H
#define CARD_EFFECT_ARGS_H

/* What triggered an effect (the event field): X(name, value, the game's own label, which GetEffectEventName returns).
   The phases go without a prefix. */
// clang-format off
#define EACH_EFFECT_EVENT(X) \
    X(DRAW_PHASE, 1, str_draw_phase) \
    X(STANDBY_PHASE, 2, str_standby_phase) \
    X(MAIN_PHASE_END, 3, str_when_the_main_phase_ends) \
    X(BATTLE_PHASE_END, 4, str_when_the_battle_phase_ends) \
    X(END_PHASE, 5, str_end_phase) \
    X(CARD_EFFECT_EVENT_SUMMONED, 6, str_when_monster_is_successfully_summoned) \
    X(CARD_EFFECT_EVENT_FLIP_SUMMONED, 7, str_when_monster_is_successfully_flip_summon) \
    X(CARD_EFFECT_EVENT_SPECIAL_SUMMONED, 8, str_when_monster_is_successfully_special_sum) \
    X(CARD_EFFECT_EVENT_MONSTER_SET, 9, str_when_monster_is_set) \
    X(CARD_EFFECT_EVENT_SPELL_TRAP_SET, 10, str_when_spell_trap_card_is_set) \
    X(CARD_EFFECT_EVENT_POSITION_CHANGED, 11, str_when_position_of_monster_changes) \
    X(CARD_EFFECT_EVENT_DESTROYED, 12, str_when_card_on_the_field_is_destroyed) \
    X(CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE, 13, str_when_monster_is_destroyed_in_battle) \
    X(CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD, 14, str_when_card_is_sent_to_the_graveyard) \
    X(CARD_EFFECT_EVENT_EQUIPPED, 15, str_when_equip_card_is_equipped) \
    X(CARD_EFFECT_EVENT_ATTACK_DECLARED, 16, str_when_attack_is_declared) \
    X(CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION, 17, str_damage_step_before_damage_calculation) \
    X(CARD_EFFECT_EVENT_18, 18, 0) \
    X(CARD_EFFECT_EVENT_DAMAGE_STEP, 19, str_during_the_damage_step) \
    X(CARD_EFFECT_EVENT_BATTLE_DAMAGE, 20, str_when_battle_damage_occurs) \
    X(CARD_EFFECT_EVENT_DAMAGE, 21, str_when_damage_occurs)
// clang-format on

#define EFFECT_EVENT_CONSTANT(name, value, label) name = value,
enum CardEffectEvent
{
    EACH_EFFECT_EVENT(EFFECT_EVENT_CONSTANT)
};
typedef enum CardEffectEvent CardEffectEvent16 __attribute__((mode(HI)));

/* where the card of an effect is when the effect starts */
enum EffectOrigin
{
    ORIGIN_HAND = 1,
    ORIGIN_SET = 2, /* it is flipped up for it */
    ORIGIN_MONSTER = 3,
    ORIGIN_GRAVEYARD = 4,
    ORIGIN_UNK_5 = 5,   /* only tested, by CanTargetMaskOfBrutality; nothing passes it */
    ORIGIN_FACE_UP = 6, /* a Spell or Trap that already was */
};
typedef enum EffectOrigin EffectOrigin16 __attribute__((mode(HI)));

/* A link of the effect chain (EffectContext.chain), and what the card-effect dispatchers (EffectDispatchCondition/Execute) and the per-card
   handlers receive in r0.  Layout from the handlers' accesses
   (_F_0803B2F4 matches with it). */
struct CardEffectArgs
{
    u16 player:1;
    u16 location:8; /* the effect card's player << 7 | index into Duelist.cards */
    EffectOrigin16 origin:4;
    CardEffectEvent16 event:6 __attribute__((packed));
    u8 negated:1; /* queued action 80 (NegateChainLink) sets it on the chain link that EffectNegateActivation
                     negates; its handler then does nothing */
    u8 goes_to_graveyard:1; /* negated link still goes to the graveyard after the chain */
    u8 unused_2_5:3;
    u8 unused_3;
    u16 event_value; /* event-dependent payload: location for DestroySummoned, LP amount for GainLpOnBattleDamage,
                  packed [player, slot] for Cut4657, or the first operand for the event's trigger */
    u16 event_value_2; /* second event-dependent payload: location for SasukeSamurai4 and MechaDogMarron */
    u8 target_count:4;
    u8 unused_8_4:4;
    u8 targets[8]; /* their locations */
    u8 unused_11_0:5;
    u8 unused_11_5:1;
    u8 unused_11_6:2;
    u8 unused_12[2];
    u16 unused_14; /* never written; F_08059434 and finishSummon test it (always 0) */
    u8 unused_16[2];
};

/* the effects waiting to resolve, the last one first */
struct CardChain
{
    struct CardEffectArgs links[24];
    u8 last_link_player:1;
    u8 length:7;
    u8 initial_length; /* links from before the responses; duplicates merged out */
    u8 unused_242[2];
};

/* what TriggerCardEffectEventAtLocation takes */
#define EFFECT_TRIGGER(player, event, origin, location) \
    (((player) & 1) << 31 | ((event) & 63) << 25 | ((origin) & 15) << 21 | ((location) & 0xFF))
#define TRIGGER_PLAYER(trigger)   ((trigger) >> 31)
#define TRIGGER_EVENT(trigger)    (((trigger) & 0x7E000000) >> 25)
#define TRIGGER_ORIGIN(trigger)   (((trigger) & 0x1E00000) >> 21)
#define TRIGGER_LOCATION(trigger) ((trigger) & 0xFF)

/* the player bit as the code tests it, through byte 0 */
#define CARD_EFFECT_ARGS_PLAYER(args) (((u8 *)(args))[0] & 1)
/* the same bit shifted out of byte 0; needed where old_agbcc must keep the ldrb/lsls/lsrs shape */
#define CARD_EFFECT_ARGS_PLAYER_SHIFT(args) ((u32)(((u8 *)(args))[0] << 31) >> 31)
/* origin as the code tests it, through byte 1 */
#define CARD_EFFECT_ARGS_ORIGIN_IS(args, v) ((0x1E & ((u8 *)(args))[1]) == (v) << 1)
/* ATTACK_DECLARED payload: the attacking monster's player in the low byte and its slot in the high byte */
#define CARD_EFFECT_ARGS_ATTACKER_PLAYER(args) ((args)->event_value & 0xFF)
#define CARD_EFFECT_ARGS_ATTACKER_SLOT(args)   ((args)->event_value >> 8)
#endif
