#include "global.h"

void F_080159B8(u32 a0, u32 a1, u32 a2, u16 a3) {
    s32 v0;
    v0 = GetCardLocationAtSlot(a0, 0, a1);
    if (v0 != 255) F_08012460((u8)v0, a2, a3);
}
