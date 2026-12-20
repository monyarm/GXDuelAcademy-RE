#ifndef EFFECT_CONTEXT_H
#define EFFECT_CONTEXT_H

#include "structs/ChainLink.h"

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
    struct ChainLink
        unk_5A4[2]; /* passed to the card_effect_table hook at unk_7DC as its args (_F_08066088) */
    u8 unk_5D4[0x1B4];
    u8 unk_788;
    u8 unk_789[0x33];
    u32 unk_7BC_0:10;
    u32 unk_7BC_10:8;
    u32 unk_7BC_18:14;
    u8 unk_7C0[0x6];
    u8 unk_7C6; /* current effect id */
    u8 unk_7C7[0x9];
    s16 unk_7D0; /* card_effect_table index of the card (FindCardEffect, _F_08066088) */
    u8 unk_7D2[0x2];
    u32 unk_7D4;
    u8 unk_7D8_0:7;
    u8 unk_7D8_7:1;
    u8 unk_7D9[0x3];
    void *unk_7DC; /* a card_effect_table hook (entry + 20), called with &unk_5A4[0] */
    u32 unk_7E0;
    u8 unk_7E4[0x20];
    u8 unk_804;
    u8 unk_805;
    u8 unk_806[0x2];
    u8 unk_808; /* read by the fusion/ritual summon effects */
    u8 unk_809;
    u8 unk_80A;
    u8 unk_80B[0x7];
    u8 unk_812;
    u8 unk_813[0x81];
    u8 unk_894;
    u8 unk_895[0x7F];
    u8 unk_914;
    u8 unk_915;
    u16 unk_916;
    u16 unk_918;
    u8 unk_91A[0x2];
}; /* size 0x91C */

extern struct EffectContext EffectContext;

#endif
