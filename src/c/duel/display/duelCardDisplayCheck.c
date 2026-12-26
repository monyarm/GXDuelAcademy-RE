#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/DuelField.h"

void LoadTokenDisplayToVram(u32 token);
void LoadCardDisplayToVram(u32 card);

void DuelCardDisplayCheck(struct CardListEntry *entry) {
    if (IS_TOKEN_SLOT(LOCATION_SLOT(entry->location)))
        LoadTokenDisplayToVram(LOCATION_CARD(entry->location).card);
    else LoadCardDisplayToVram(entry->card);
}
