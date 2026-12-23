#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/Duelist.h"

/* adds the card at `location` to the card list, unless it is in it already */
void AddLocationToCardList(u8 location) {
    struct CardListHalf *list = CardListData.unk_0;
    s32 i;

    for (i = 0; i < list->count; i++)
        if (list->entries[i].location == location) return;
    list->entries[list->count].card = LOCATION_CARD(location).card;
    list->entries[list->count].location = location;
    list->entries[list->count].unk_0_19 = 0;
    list->count++;
}
