#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/Duelist.h"

extern const u8 card_bitmaps[][80 * 80];
extern const u8 *token_pointer_table[];

/* the picture of the card of a list's entry, a Token's too */
const u8 *GetCardFieldSpritePtr(const struct CardListEntry *entry) {
    u32 location = entry->location;

    if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)))
        return token_pointer_table[LOCATION_CARD(location).card] + 128;
    return card_bitmaps[entry->card];
}
