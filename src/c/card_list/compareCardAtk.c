#include "global.h"

s32 CompareCardAtk(u16 half, u32 row_a, u32 row_b) {
    s32 key;
    key = GetAtkSortKey((u16)GetCardListCard(half, row_b));
    return key - GetAtkSortKey((u16)GetCardListCard(half, row_a));
}
