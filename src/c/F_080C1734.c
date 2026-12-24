#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"

s32 __modsi3(s32 a0, s32 a1);

void F_080C1734(void) {
    u32 t = CardListData.unk_0[0].unk_70C0_12;
    s32 i = 0;
    s32 x = 0x80;
    u32 r;

    for (; i <= 2; i++) {
        r = (u32)__modsi3(t + i, 3);
        r <<= 16;
        AddOamEntry(0x100000 | x, OBJ_16x16, (u16)(((r >> 15) + 0x2CC) | 0x3800));
        x += 0x28;
    }
}
