#include "global.h"
#include "game/card.h"
extern struct
{
    u32 unk_0_0:1;
    u32 unk_0_1:1;
    u8 unk_0_2:1;
    u32 card:14;
    u32 unk_0_17:15;
    u8 unk_4[2];
    u16 unk_6;
    u32 unk_8;
    s32 atk;
    s32 def;
    u8 unk_14[16];
    u32 unk_24;
    u32 unk_28;
} UnkRam_0200A240;

void F_08002628(void);

void F_08003B5C(u16 card, u16 a, u32 b, u32 c) {
    F_08002628();
    UnkRam_0200A240.card = card;
    UnkRam_0200A240.atk = CARD_STATS_ATK(card_stats[card]) * 10;
    UnkRam_0200A240.def = CARD_STATS_DEF(card_stats[card]) * 10;
    UnkRam_0200A240.unk_6 = a;
    UnkRam_0200A240.unk_24 = b;
    UnkRam_0200A240.unk_28 = c;
    UnkRam_0200A240.unk_0_1 = 0;
}
