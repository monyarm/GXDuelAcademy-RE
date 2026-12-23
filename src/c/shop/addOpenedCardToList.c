#include "global.h"
#include "structs/CardListData.h"

void AddToCardGroups(struct CardListHalf *list, u16 card, s32 index);

/* adds a card of a pack to the list; its index */
u16 AddOpenedCardToList(u16 pack, u16 rarity, u16 card, u16 unk) {
    struct CardListHalf *list = &CardListData.unk_0[0];
    struct CardListEntry *entry = &list->entries[list->count++];

    entry->card = card;
    if (rarity != 0) {
        entry->location = unk + 128;
        entry->unk_0_19 = rarity - 1;
    } else {
        entry->location = unk;
        entry->unk_0_19 = 0;
    }
    entry->count = pack;
    AddToCardGroups(list, card, list->count - 1);
    return list->count - 1;
}
