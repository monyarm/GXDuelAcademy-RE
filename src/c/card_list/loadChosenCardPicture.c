#include "global.h"
#include "structs/CardListData.h"

void LoadChosenCardPicture(struct CardListEntry *entry) {
    if (CardListData.screen == LIST_SCREEN_DUEL) DuelCardDisplayCheck(entry);
    else LoadCardDisplayToVram(entry->card);
}
