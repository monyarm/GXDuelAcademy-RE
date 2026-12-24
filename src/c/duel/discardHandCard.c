#include "global.h"

s32 DiscardHandCard(u32 a0, u32 a1, u16 a2) {
    u8 v0;
    s32 v1;
    v0 = GetCardLocationAtSlot(a0, 15, a1, a1);
    if (v0 == 255) {
        v1 = 0;
    } else {
        v1 = (u16)DiscardCard(a0, v0, a2);
    }
    return v1;
}
