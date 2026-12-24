#include "global.h"

s32 CompareCardSubtypes(u16 a0, u32 a1, u32 a2) {
    s32 v0;
    v0 = GetSubtypeOfCard((u16)GetCardListCard(a0, a2));
    return v0 - GetSubtypeOfCard((u16)GetCardListCard(a0, a1));
}
