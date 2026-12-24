#include "global.h"

extern u16 card_sort_rank[];

s32 CompareCardNames(u16 a0, u32 a1, u32 a2) {
    s32 v0;
    v0 = GetCardListCard(a0, a1);
    return card_sort_rank[v0] - card_sort_rank[GetCardListCard(a0, a2)];
}
