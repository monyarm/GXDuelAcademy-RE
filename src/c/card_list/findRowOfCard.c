#include "global.h"
#include "structs/CardListData.h"
u16 GetCardListCard(u32 list, u32 entry);

/* the row of a card in a sorted list, -1 if it is not there */
s32 FindRowOfCard(u16 list, u16 sort, u16 card) {
    struct CardListHalf *half = &CardListData.unk_0[list];
    s32 row;

    for (row = 0; row < half->unk_12C0[sort]; row++)
        if (GetCardListCard(list, half->unk_12E8[sort][row]) == card) return row;
    return -1;
}
