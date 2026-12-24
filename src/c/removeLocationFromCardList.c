#include "global.h"
#include "structs/CardListData.h"

void RemoveLocationFromCardList(u8 location) {
    struct CardListHalf *list = &CardListData.unk_0[0];
    s32 i;

    for (i = 0; i < list->count; i++) {
        if (list->entries[i].location == location) {
            list->count--;
            for (; i < list->count; i++) list->entries[i] = list->entries[i + 1];
            return;
        }
    }
}
