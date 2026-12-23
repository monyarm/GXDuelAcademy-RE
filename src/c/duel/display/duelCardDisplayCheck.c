#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/DuelField.h"

void F_080856C4(u32 token);
void LoadCardDisplayToVram(u32 card);

void DuelCardDisplayCheck(struct CardListEntry *entry) {
    if (IS_TOKEN_SLOT(entry->location & 127)) F_080856C4(LOCATION_CARD(entry->location).card);
    else LoadCardDisplayToVram(entry->card);
}
