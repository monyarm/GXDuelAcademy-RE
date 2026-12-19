#ifndef CARD_EFFECT_ARGS_H
#define CARD_EFFECT_ARGS_H

/* The record the card-effect dispatchers (EffectDispatchCondition/Execute) and the per-card
   handlers receive in r0; DuelState+0x24 points at one.  Layout from the handlers' accesses
   (_F_0803B2F4 matches with it); fields unk_<offset>[_<bit>] until named. */
struct CardEffectArgs
{
    u16 player:1;
    u16 location:8; /* the effect card's player << 7 | index into Duelist.cards */
    u16 unk_0_9:7;
    u8 unk_2; /* bit 3 set: the handlers return at once */
    u8 unk_3;
    u16 unk_4;
    u16 unk_6;
    u8 unk_8;
    u8 unk_9;
};

#endif
