#include "global.h"
#include "structs/CardListData.h"

/* the index of a card in a list, the list's length without one */
u32 FindCardInList(u16 list, u16 card) {
    struct CardListHalf *half = &CardListData.unk_0[list];
    s32 i;

    for (i = 0; i < half->count; i++) {
        struct CardListEntry entry = half->entries[i];

        if (entry.card == card) break;
    }
    return (u16)i;
}
