#include "global.h"

s32 CompareCardAttributes(u16 half, s32 row_a, u32 row_b) {
    s32 key;
    key = GetCardAttributeOrKind((u16)GetCardListCard(half));
    return key - GetCardAttributeOrKind((u16)GetCardListCard(half, row_b));
}
