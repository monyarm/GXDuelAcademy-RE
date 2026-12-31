#ifndef EFFECT_CONTEXT_H
#define EFFECT_CONTEXT_H

#include "structs/CardEffectArgs.h"

/* values of EffectContext.handler_step: the dispatchers set 128 for the first call of a
   handler; it returns the next step (0 ends the handler) */
enum EffectHandlerStep
{
    EFFECT_HANDLER_STEP_DONE = 0,
    EFFECT_HANDLER_STEP_10 = 10,
    EFFECT_HANDLER_STEP_SUMMONED = 98, /* a Fusion or Ritual Monster has been summoned */
    EFFECT_HANDLER_STEP_100 = 100,
    EFFECT_HANDLER_STEP_120 = 120,
    EFFECT_HANDLER_STEP_121 = 121,
    EFFECT_HANDLER_STEP_122 = 122,
    EFFECT_HANDLER_STEP_123 = 123,
    EFFECT_HANDLER_STEP_124 = 124,
    EFFECT_HANDLER_STEP_125 = 125,
    EFFECT_HANDLER_STEP_126 = 126,
    EFFECT_HANDLER_STEP_127 = 127,
    EFFECT_HANDLER_STEP_START = 128,
} __attribute__((packed));
/* the enum in 16 bits: old_agbcc computes in the width of a bitfield's declared type, and handlers
   that step on from the value they switched on match only in 16 bits */
typedef enum EffectHandlerStep EffectHandlerStep16 __attribute__((mode(HI)));

/* RunResponseStep: the players may answer an event or the last effect of the chain */
enum ResponseStep
{
    RESPONSE_NONE = 0,
    RESPONSE_LOOK = 1, /* whether the player has a card for it */
    RESPONSE_ASK = 2,
    RESPONSE_ANSWER = 3,
    RESPONSE_CHOOSE_CARD = 4,
    RESPONSE_RUN_COMMAND = 5,
    RESPONSE_OVER = 6,
    RESPONSE_SEND = 11, /* the player with the other GBA is asked there */
    RESPONSE_WAIT = 12,
    RESPONSE_AI = 21,
    RESPONSE_AFTER_SUMMON = 200, /* begins when the monster is on the field */
};
typedef enum ResponseStep ResponseStep16 __attribute__((mode(HI)));
/* the same step for the other duelist, who is asked after the first one */
#define SECOND_RESPONSE(step) ((step) + 100)

/* RunEffectActivation: the effect in respond_to[0] on its way into the chain */
enum ActivationStep
{
    ACTIVATION_NONE = 0,
    ACTIVATION_START = 1,
    ACTIVATION_PAY_COST = 10,
    ACTIVATION_WAIT_FOR_COST = 11, /* paid by the player with the other GBA */
    ACTIVATION_SELECT_TARGETS = 20,
    ACTIVATION_WAIT_FOR_TARGETS = 21,
    ACTIVATION_JOIN_CHAIN = 100,
};
typedef enum ActivationStep ActivationStep8 __attribute__((mode(QI)));
typedef enum ActivationStep ActivationStep32 __attribute__((mode(SI)));

/* RunChainResolution: the links of the chain take effect, the last one first */
enum ResolveStep
{
    RESOLVE_NONE = 0,
    RESOLVE_START = 1,
    RESOLVE_SHOW_CHAIN = 2,
    RESOLVE_WAIT_FOR_CHAIN = 3,
    RESOLVE_WAIT_FOR_OTHER = 4, /* the other GBA shows the chain too */
    RESOLVE_LINK = 5,
    RESOLVE_RUN_HANDLER = 6,
    RESOLVE_WAIT_FOR_HANDLER = 7, /* run by the other GBA */
    RESOLVE_LINK_DONE = 10,
    RESOLVE_NEXT_LINK = 100,
};
typedef enum ResolveStep ResolveStep8 __attribute__((mode(QI)));

/* The code reaches up to +0x918 through this
   base; the RAM after it (0x02020620..) is used through other names. */
typedef u16 (*EffectHook)(struct CardEffectArgs *args, struct CardEffectArgs *target);

struct EffectContext
{
    u8 unused_0; /* never accessed (the whole context is cleared by FastClearMemory) */
    u8 unused_1[0x2D3];
    struct CardEffectArgs unused_2D4[2]; /* never written; its [1].unused_14 tests below are always false */
    struct CardChain chain;
    struct CardEffectArgs pending[24]; /* the effects waiting for their turn */
    u8 unused_788_0:1;
    u8 pending_count:7;
    u8 unused_789[3];
    struct CardEffectArgs respond_to[2];
    u32 unused_7BC_0:1;
    u16 pending_step:8; /* RunPendingEffects */
    u32 unused_7BC_9:1;
    ResponseStep16 respond_step:8 __attribute__((packed));
    u32 prompt_step:7;    /* PromptChainResponse */
    u8 prompt_in_chain:1; /* about respond_to[1], the last effect of the chain, not the event respond_to[0] */
    ActivationStep32 activation_step:8 __attribute__((packed));
    u32 cost_step:8;
    u16 select_target_step:8 __attribute__((packed));
    u16 select_target_value:8 __attribute__((packed));
    u32 unused_7C0_26:6;
    u8 unused_7C4[2];
    EffectHandlerStep16 handler_step:8;
    u8 handler_counter;     /* what is left to do, or done, over the handler's steps */
    u16 handler_location:8; /* the card the handler asked about */
    u16 handler_index:8;
    u8 chain_step; /* RunChainBuilding */
    u8 unused_7CB;
    u8 unused_7CC_0:1; /* never set; AreEventsBlocked tests it */
    ResolveStep8 resolve_step:7;
    u8 unused_7CD;
    u16 players_who_drew:8; /* a bit per player: during the resolving effect, for Solemn Wishes */
    u8 unused_7CF;
    s16 effect_index;
    u8 unused_7D2[2];
    u32 (*handler)(struct CardEffectArgs *args, struct CardEffectArgs *target);
    u8 listing_location; /* the card whose cost or target list is open */
    u8 unused_7D9[3];
    EffectHook cost_hook; /* called with DuelEngine.effect and .effect_target */
    EffectHook select_target_hook;
    u8 unused_7E4[4];
    /* another card's effect that a handler runs in place of its own (RunBorrowedEffect) */
    struct CardEffectArgs borrowed_effect;
    EffectHook borrowed_handler;
    u8 request_frames; /* since the computer removed the last card from the hand */
    u8 cards_left;     /* that the computer still has to remove */
    u8 unused_806[2];
    u8 monster_to_summon;   /* the Fusion or Ritual Monster, a location */
    u8 summon_record_index; /* the Fusion or Ritual Monster's entry in its material table */
    u8 candidate_count;     /* material locations in candidate_locations, or in the card list */
    u8 unused_80B[7];
    u8 candidate_locations[0x82];
    /* the cards whose effects wait at the same time: the player's, then the opponent's; each puts their own in
       order */
    u8 order_locations[128];
    u8 order_count;
    u8 own_upkeep_count; /* how many of them are the turn player's upkeep costs; never read */
    u16 order_counts[2]; /* by player */
    u8 unused_91A[6];
    u16 handler_value;   /* kept by a handler between its steps: the Fusion Monster De-Fusion sent back, the
                          cards Chaos Emperor Dragon sent to the Graveyard */
    u8 handler_cards[6]; /* the same for card locations: the five cards of Painful Choice */
    u8 unused_928[4];
};
ASSERT_SIZE(EffectContext, 0x92C); /* cleared by ClearDuel and ActionSetLifePoints */

extern struct EffectContext EffectContext;

#endif
