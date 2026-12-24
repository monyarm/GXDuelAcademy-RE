#ifndef EFFECT_CONTEXT_H
#define EFFECT_CONTEXT_H

#include "structs/CardEffectArgs.h"

/* values of EffectContext.handler_step: the dispatchers set 128 for the first call of a
   handler; it returns the next step (0 ends the handler) */
enum EffectHandlerStep
{
    EFFECT_HANDLER_STEP_DONE = 0,
    EFFECT_HANDLER_STEP_10 = 10,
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

/* The code reaches up to +0x918 through this
   base; the RAM after it (0x02020620..) is used through other names. */
typedef u16 (*EffectHook)(struct CardEffectArgs *args, struct CardEffectArgs *target);

struct EffectContext
{
    u8 unk_0;
    u8 unk_1[0x2D3];
    struct CardEffectArgs unk_2D4[2];
    struct CardChain chain;
    struct CardEffectArgs pending[24]; /* the effects waiting for their turn */
    u8 unk_788_0:1;
    u8 pending_count:7;
    u8 unk_789[3];
    struct CardEffectArgs unk_78C[2]; /* what the player is asked to respond to */
    u32 unk_7BC_0:1;
    u16 unk_7BC_1:8;
    u32 unk_7BC_9:1;
    u16 unk_7BC_10:8 __attribute__((packed));
    u32 unk_7BC_18:7;
    u8 unk_7BC_25:1;
    u32 unk_7BC_26:8 __attribute__((packed));
    u32 cost_step:8;
    u16 select_target_step:8 __attribute__((packed));
    u16 unk_7C0_18:8 __attribute__((packed));
    u32 unk_7C0_26:6;
    u8 unk_7C4[2];
    EffectHandlerStep16 handler_step:8;
    u8 handler_counter;     /* what is left to do, or done, over the handler's steps */
    u16 handler_location:8; /* the card the handler asked about */
    u16 unk_7C8_8:8;
    u8 unk_7CA[2];
    u8 unk_7CC_0:1;
    u8 unk_7CC_1:7;
    u8 unk_7CD[3];
    s16 effect_index;
    u8 unk_7D2[2];
    u32 (*handler)(struct CardEffectArgs *args, struct CardEffectArgs *target);
    u8 unk_7D8; /* location of the card whose cost or target list is open */
    u8 unk_7D9[3];
    EffectHook cost_hook; /* called with DuelEngine.effect and .effect_target */
    EffectHook select_target_hook;
    u8 unk_7E4[4];
    /* another card's effect that a handler runs in place of its own (RunBorrowedEffect) */
    struct CardEffectArgs borrowed_effect;
    EffectHook borrowed_handler;
    u8 unk_804;
    u8 unk_805;
    u8 unk_806[2];
    u8 unk_808; /* read by the fusion/ritual summon effects */
    u8 unk_809;
    u8 unk_80A;
    u8 unk_80B[7];
    u8 unk_812;
    u8 unk_813[0x81];
    u8 unk_894;
    u8 unk_895[0x7F];
    u8 unk_914;
    u8 unk_915;
    u16 unk_916;
    u16 unk_918;
    u8 unk_91A[6];
    u16 handler_value;   /* kept by a handler between its steps: the Fusion Monster De-Fusion sent back, the
                          cards Chaos Emperor Dragon sent to the Graveyard */
    u8 handler_cards[6]; /* the same for card locations: the five cards of Painful Choice */
    u8 unk_928[4];
}; /* size 0x92C (cleared by _F_08022B6C and _F_0801EABC) */

extern struct EffectContext EffectContext;

#endif
