#ifndef TIMED_DUEL_SCREEN_H
#define TIMED_DUEL_SCREEN_H

#include "structs/ObjAnime.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct TimedDuelScreen
{
    u8 unk_0[0xA];
    u16 unk_A_0:4;
    u16 unk_A_4:8;
    u16 unk_A_12:4;
    u16 date_year:6; /* a struct Date without its padding */
    u16 date_month:4;
    u16 date_day:6;
    u16 unk_E;
    u8 unk_10[6];
    u8 unk_16_0:4;
    u8 unk_16_4:4;
    u8 unk_17_0:4;
    u8 unk_17_4:4;
    u32 unk_18_0:14;
    u32 unk_18_14:9;
    u32 unk_18_23:9;
    u8 unk_1C_0:3;
    u8 unk_1C_3:5;
    u8 unk_1D[1];
    u16 unk_1E;
    u32 unk_20;
    struct ObjAnime objects[2]; /* _F_080EB160, _F_080C98CC */
}; /* size 0x4C */

extern struct TimedDuelScreen TimedDuelScreen;

#endif
