#ifndef CARD_EFFECT_ARGS_H
#define CARD_EFFECT_ARGS_H

/* The record the card-effect dispatchers (EffectDispatchCondition/Execute) and the per-card
   handlers receive in r0; DuelState+0x24 points at one.  Layout from the handlers' accesses
   (_F_0803B2F4 matches with it); fields unk_<offset>[_<bit>] until named. */
struct CardEffectArgs
{
    u16 player:1;
    u16 location:8; /* the effect card's player << 7 | index into Duelist.cards */
    u16 unk_0_9:4;  /* 6 for Harpies' Hunting Ground and Fusion Gate; SelectTargetEquip switches on 1..6 */
    u16 unk_0_13:3; /* the low bits of the event (CARD_EFFECT_ARGS_EVENT) */
    u8 unk_2;       /* bits 0..2: the high bits of the event; bit 3: negated (CARD_EFFECT_ARGS_NEGATED) */
    u8 unk_3;
    u16 unk_4;
    u16 unk_6;
    u8 unk_8;  /* bits 0..3: the number of targets chosen (CARD_EFFECT_ARGS_TARGET_COUNT) */
    u8 target; /* the chosen target's location */
};

/* The 6-bit event at bits 13..18 of the first word (what triggered the effect: 2 battle
   (stateMachineBattlePhase), 7 flip, ...) straddles the u16 and unk_2, so the code reads it by
   masking the whole word: */
#define CARD_EFFECT_EVENT_FLIP              7  /* the card was flipped (FLIP effects) */
#define CARD_EFFECT_EVENT_GRAVEYARD         14 /* sent to the Graveyard (Horn of Light; _F_080188AC) */
#define CARD_EFFECT_ARGS_EVENT(args)        FIELD(*(u32 *)(args), 13, 6)
#define CARD_EFFECT_ARGS_EVENT_IS(args, ev) ((*(u32 *)(args) & (0x3F << 13)) == (ev) << 13)
/* the effect was negated (bit 3 of unk_2: queued action 80, NegateChainLink, sets it on the chain link
   that EffectNegateActivation negates); its handler then does nothing. The code masks the byte. */
#define CARD_EFFECT_ARGS_NEGATED(args) BIT((args)->unk_2, 3)
/* the number of targets chosen, as the code reads it (a mask of the byte) */
#define CARD_EFFECT_ARGS_TARGET_COUNT(args) ((args)->unk_8 & 15)
/* unk_0_9 as the code tests it, through byte 1 */
#define CARD_EFFECT_ARGS_UNK_0_9_IS(args, v) ((0x1E & ((u8 *)(args))[1]) == (v) << 1)
/* unk_0_9 and the event tested together (bits 9..18) */
#define CARD_EFFECT_ARGS_IS(args, unk_0_9, ev) \
    ((*(u32 *)(args) & (0x3FF << 9)) == ((ev) << 13 | (unk_0_9) << 9))

#endif
