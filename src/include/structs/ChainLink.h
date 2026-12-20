#ifndef CHAIN_LINK_H
#define CHAIN_LINK_H

#include "structs/CardEffectArgs.h"

/* One link of the effect chain (EffectContext.chain[], indexed by EffectContext.chain_length; NegateChainLink sets the negated bit of a link's args). Fields
   unk_<offset>[_<bit>] until named. */
struct ChainLink
{
    struct CardEffectArgs args;
    u8 unk_A[0x7];
    u8 unk_11_0:5;
    u8 unk_11_5:1;
    u8 unk_11_6:2;
    u8 unk_12[0x2];
    u16 unk_14;
    u8 unk_16[0x2];
};

#endif
