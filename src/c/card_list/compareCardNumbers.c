#include "global.h"

s32 CompareCardNumbers(u16 half, s32 row_a, u32 row_b) {
    s32 card;
    card = GetCardListCard(half);
    return card - GetCardListCard(half, row_b);
}
