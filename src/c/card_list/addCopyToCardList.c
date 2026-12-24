#include "global.h"
#include "structs/CardListData.h"
u32 GetCardListCard(u16 list, s32 index);

/* counts one more copy of `card` in the card list (the location field holds the copies here); returns its entry */
u16 AddCopyToCardList(u16 card) {
    struct CardListHalf *list = CardListData.lists;
    struct CardListEntry *entry;
    s32 i;

    for (i = 0; i < list->count; i++) {
        if (GetCardListCard(0, i) == card) {
            list->entries[i].location++;
            return i;
        }
    }
    entry = &list->entries[list->count++];
    entry->unk_0_19 = 0;
    entry->card = card;
    entry->location = 1;
    return list->count - 1;
}
