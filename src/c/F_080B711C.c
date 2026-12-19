#include "global.h"

s32 F_080B711C(u16 a0, u32 a1, u32 a2) {
    s32 v0;
    v0 = F_080B6E78((u16)GetCardListCard(a0, a2));
    return v0 - F_080B6E78((u16)GetCardListCard(a0, a1));
}
