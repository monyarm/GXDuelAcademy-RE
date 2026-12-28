#include "global.h"

s32 CompareCardListUnowned(u16 half, u32 a, u32 b) {
    s32 unowned;
    unowned = IsCardUnowned((u16)GetCardListCard(half, b));
    return unowned - IsCardUnowned((u16)GetCardListCard(half, a));
}
