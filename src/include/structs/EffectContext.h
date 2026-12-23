#ifndef EFFECT_CONTEXT_H
#define EFFECT_CONTEXT_H

#include "structs/ChainLink.h"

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

/* fields unk_<offset>[_<bit>] until named.  The code reaches up to +0x918 through this
   base; the RAM after it (0x02020620..) is used through other names. */
struct EffectContext
{
    u8 unk_0;
    u8 unk_1[0x2D3];
    struct ChainLink chain[26]; /* 0x544 - 0x2D4 = 26 links of 0x18 */
    u8 unk_544_0:1;
    u8 chain_length:7;
    u8 unk_545;
    u8 unk_546[0x5E];
    struct ChainLink hook_args[2];
    u8 unk_5D4[0x1B4];
    u8 unk_788;
    u8 unk_789[0x33];
    u32 unk_7BC_0:10;
    u32 unk_7BC_10:8;
    u32 unk_7BC_18:14;
    u32 unk_7C0_0:2;
    u32 cost_step:8;
    u16 select_target_step:8 __attribute__((packed));
    u16 unk_7C0_18:8 __attribute__((packed));
    u32 unk_7C0_26:6;
    u8 unk_7C4[2];
    EffectHandlerStep16 handler_step:8;
    u8 unk_7C7[9];
    s16 effect_index; /* card_effect_table index of the card (FindCardEffect) */
    u8 unk_7D2[2];
    u32 handler; /* the card-effect handler running its steps (card_effect_table entry +4) */
    u8 unk_7D8;  /* location of the card whose cost or target list is open */
    u8 unk_7D9[3];
    void *cost_hook;          /* card_effect_table cost hook (entry + 20), called with &hook_args[0] */
    void *select_target_hook; /* card_effect_table select-target hook (entry + 24) */
    u8 unk_7E4[0x20];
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
