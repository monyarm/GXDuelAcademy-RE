#include "global.h"

s32 CompareCardDef(u16 half, u32 row_a, u32 row_b) {
    s32 key;
    key = GetDefSortKey((u16)GetCardListCard(half, row_b));
    return key - GetDefSortKey((u16)GetCardListCard(half, row_a));
}
