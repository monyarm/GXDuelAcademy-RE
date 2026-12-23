#include "global.h"
#include "structs/TextState.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/DuelField.h"

extern const u8 card_palettes[][128];
extern const u8 *const token_pointer_table[];

/* the palette of an entry's artwork */
const u8 *RenderCardFieldSprite(struct CardListEntry *entry) {
    if (IS_TOKEN_SLOT(entry->location & 127)) return token_pointer_table[LOCATION_CARD(entry->location).card];
    return card_palettes[entry->card];
}
