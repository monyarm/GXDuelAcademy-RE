#include "global.h"

extern u16 card_sort_rank[];

s32 CompareCardNames(u16 half, u32 row_a, u32 row_b) {
    s32 card;
    card = GetCardListCard(half, row_a);
    return card_sort_rank[card] - card_sort_rank[GetCardListCard(half, row_b)];
}
