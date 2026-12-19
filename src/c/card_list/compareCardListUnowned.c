#include "global.h"

s32 CompareCardListUnowned(u16 half, u32 a, u32 b) {
    s32 v0;
    v0 = IsCardUnowned((u16)GetCardListCard(half, b));
    return v0 - IsCardUnowned((u16)GetCardListCard(half, a));
}
