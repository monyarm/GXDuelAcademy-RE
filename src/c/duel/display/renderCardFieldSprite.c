#include "global.h"
#include "structs/TextState.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/DuelField.h"
#include "structs/TokenArt.h"

extern const u8 card_palettes[][128];

/* the palette of an entry's artwork */
const u8 *RenderCardFieldSprite(struct CardListEntry *entry) {
    if (IS_TOKEN_SLOT(LOCATION_SLOT(entry->location)))
        return (const u8 *)token_pointer_table[LOCATION_CARD(entry->location).card]->palette;
    return card_palettes[entry->card];
}
