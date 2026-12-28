#include "global.h"

s32 CompareCardSubtypes(u16 half, u32 row_a, u32 row_b) {
    s32 subtype;
    subtype = GetSubtypeOfCard((u16)GetCardListCard(half, row_b));
    return subtype - GetSubtypeOfCard((u16)GetCardListCard(half, row_a));
}
