#include "global.h"

s32 CompareCardAttributes(u16 a0, s32 a1, u32 a2) {
    s32 v0;
    v0 = GetCardAttributeOrKind((u16)GetCardListCard(a0));
    return v0 - GetCardAttributeOrKind((u16)GetCardListCard(a0, a2));
}
