#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/Duelist.h"

/* adds the card at a location to the list unless it holds the same card already */
void AddToListOnce(u8 location) {
    s32 i = 0;
    struct CardListHalf *list = CardListData.unk_0;
    s32 count = list->count;

    for (; i < count; i++) {
        s32 other = list->entries[i].location;

        if (other == location) return;
        if (LOCATION_CARD(other).card == LOCATION_CARD(location).card) return;
    }
    list->entries[list->count].card = LOCATION_CARD(location).card;
    list->entries[list->count].location = location;
    list->entries[list->count].unk_0_19 = 0;
    list->count++;
}
