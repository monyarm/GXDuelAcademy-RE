#ifndef DUEL_STATE_H
#define DUEL_STATE_H

#include "structs/CardListData.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct DuelState
{
    u32 unk_0_0:4;
    u32 unk_0_4:9;
    u32 unk_0_13:7;
    u32 unk_0_20:12;
    u8 unk_4;
    u8 unk_5;
    u8 unk_6[2];
    u16 unk_8;
    u16 unk_A;
    u16 unk_C;
    u8 unk_E_0:3;
    u8 unk_E_3:5;
    u8 unk_F;
    u8 unk_10_0:1;
    u8 unk_10_1:7;
    u8 unk_11_0:6;
    u8 unk_11_6:1;
    u8 unk_11_7:1;
    u8 unk_12[2];
    u8 unk_14_0:1;
    u8 unk_14_1:7;
    u8 unk_15_0:6;
    u8 unk_15_6:1;
    u8 unk_15_7:1;
    u8 unk_16[2];
    u32 unk_18_0:9;
    u32 unk_18_9:16;
    u32 unk_18_25:7;
    u32 unk_1C_0:9;
    u32 unk_1C_9:8;
    u32 unk_1C_17:13;
    u32 unk_1C_30:2;
    u16 unk_20_0:2;
    u16 unk_20_2:4;
    u16 unk_20_6:8;
    u16 unk_20_14:2;
    u8 unk_22[2];
    struct CardListEntry chosen[256]; /* the cards chosen in a card list (InitEffectDialogue) */
    u32 unk_424;
    u32 unk_428_0:13;
    u32 unk_428_13:8;
    u32 unk_428_21:11;
    u32 unk_42C_0:5;
    u32 unk_42C_5:12;
    u32 unk_42C_17:15;
    u32 unk_430;
    u32 unk_434_0:12;
    u32 unk_434_12:8;
    u32 unk_434_20:4;
    u8 unk_437;
    u16 unk_438_0:6;
    u16 unk_438_6:4;
    u16 unk_438_10:6;
    u8 unk_43A[0x202];
    u16 unk_63C_0:6;
    u16 unk_63C_6:2;
    u8 unk_63D;
    u8 unk_63E;
    u8 unk_63F[0x11];
}; /* size 0x650 */

extern struct DuelState DuelState;

#endif
