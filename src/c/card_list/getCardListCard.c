#include "global.h"
#include "structs/CardListData.h"

u32 GetCardListCard(u16 list, s32 index) {
    struct CardListHalf *half;

    if (list > 1) return 0;
    half = &CardListData.unk_0[list];
    if (index < 0 || index >= half->count) return 0;
    return half->entries[index].card;
}
