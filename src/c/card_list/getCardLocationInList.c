#include "global.h"
#include "structs/CardListData.h"

/* 0 without one */
u32 GetCardLocationInList(u16 list, u16 card) {
    struct CardListHalf *half = &CardListData.unk_0[list];
    s32 i;

    for (i = 0; i < half->count; i++) {
        struct CardListEntry entry = half->entries[i];

        if (entry.card == card) return entry.location;
    }
    return 0;
}
