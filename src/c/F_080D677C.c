#include "global.h"

extern s32 card_stats[];

void F_080D677C(u16 a0) {
    s32 v0;
    F_080DEE70(14, 2);
    F_080026DC(a0);
    if ((u32)(card_stats[a0] & 248 << 17) >> 20 <= 20) {
        v0 = 2056;
    } else {
        v0 = 1799;
    }
    F_080E0CB8((u32)&VRAM + 17344, v0);
    return;
}
