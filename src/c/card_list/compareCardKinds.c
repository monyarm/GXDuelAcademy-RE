#include "global.h"

u32 GetCardListCard(u32 list, u32 index);
s32 GetCardKindOrder(u16 card);

s32 CompareCardKinds(u16 list, u32 a, u32 b) {
    s32 order = GetCardKindOrder(GetCardListCard(list, a));

    return order - GetCardKindOrder(GetCardListCard(list, b));
}
