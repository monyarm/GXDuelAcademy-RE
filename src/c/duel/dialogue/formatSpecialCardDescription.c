#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/DuelField.h"

u16 FormatSpecialSummonDescription(u32 token, void *text);

u32 FormatSpecialCardDescription(struct CardListEntry *entry, void *text) {
    if (IS_TOKEN_SLOT(entry->location & 127))
        return FormatSpecialSummonDescription(LOCATION_CARD(entry->location).card, text);
    return 0;
}
