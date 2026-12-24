#include "global.h"

s32 CompareCardRaces(u16 a0, s32 a1, u32 a2) {
    s32 v0;
    v0 = GetCardRaceSortKey((u16)GetCardListCard(a0));
    return v0 - GetCardRaceSortKey((u16)GetCardListCard(a0, a2));
}
