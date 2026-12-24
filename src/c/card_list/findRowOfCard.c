#include "global.h"
#include "structs/CardListData.h"
u16 GetCardListCard(u32 list, u32 entry);

/* -1 if it is not there */
s32 FindRowOfCard(u16 list, u16 group, u16 card) {
    struct CardListHalf *half = &CardListData.lists[list];
    s32 row;

    for (row = 0; row < half->group_counts[group]; row++)
        if (GetCardListCard(list, half->groups[group][row]) == card) return row;
    return -1;
}
