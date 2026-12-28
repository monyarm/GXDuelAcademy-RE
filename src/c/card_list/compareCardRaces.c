#include "global.h"

s32 CompareCardRaces(u16 half, s32 row_a, u32 row_b) {
    s32 key;
    key = GetCardRaceSortKey((u16)GetCardListCard(half));
    return key - GetCardRaceSortKey((u16)GetCardListCard(half, row_b));
}
