#include "global.h"

s32 CompareCardLevels(u16 half, u32 row_a, u32 row_b) {
    s32 key;
    key = GetCardLevelOrKind((u16)GetCardListCard(half, row_b));
    return key - GetCardLevelOrKind((u16)GetCardListCard(half, row_a));
}
