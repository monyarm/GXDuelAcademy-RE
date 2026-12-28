#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/RelatedCards.h"

s32 CanMoveRelatedCards(u16 to, u16 side, u32 count, struct CardListEntry *entry);

/* looks which records of a card's related cards have a card in the list; shows the only one or opens a menu of them;
   returns 0 if there is none */
s32 FindRelatedCardsInList(struct RelatedCards *related, u16 side, u16 to, u16 card) {
    u16 found[5];
    struct CardListEntry entries[2];
    u16 count = 0;
    s32 i;

    entries[0].card = card;
    entries[0].location = 1;
    for (i = 0; i < related->count; i++) {
        entries[1].card = CardIdToNumber(related->cards[i]);
        entries[1].location = 1;
        if (CanMoveRelatedCards(to, side, 2, entries)) found[count++] = i;
    }
    if (count == 0) return 0;
    if (count == 1) CardListScreen.related_index = found[0];
    else {
        for (i = 0; i < count; i++) CardListScreen.related_indices[i] = found[i];
        CardListScreen.related_count = count;
        CardListScreen.mode = LIST_MODE_RELATED_CARDS;
        CardListScreen.box_step = 0;
        SET_LIST_DIALOG_OPEN(1);
    }
    return 1;
}
