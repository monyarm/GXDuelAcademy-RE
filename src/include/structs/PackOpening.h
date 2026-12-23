#ifndef PACK_OPENING_H
#define PACK_OPENING_H

#include "game/objanime.h"

/* the screen that opens a booster pack; fields unk_<offset>[_<bit>] until named */
struct PackOpening
{
    u8 unk_0[0x17A0];
    u8 unk_17A0;
    u8 unk_17A1[3];
    u32 unk_17A4_0:9;
    u32 unk_17A4_9:8;
    u32 unk_17A4_17:7;
    u8 unk_17A7_0:1;
    u8 unk_17A7_1:7;
    u8 unk_17A8_0:1;
    u8 unk_17A8_1:7;
    u8 unk_17A9;
    u16 unk_17AA;
    u8 unk_17AC;
    u8 step; /* RunPackOpening */
    u8 unk_17AE[2];
    struct ObjAnime glows[5]; /* one per card (F_080D1B98) */
};

extern struct PackOpening PackOpening;

#endif
