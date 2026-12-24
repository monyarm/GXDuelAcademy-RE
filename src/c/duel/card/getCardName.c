#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"

const char *GetCardNameFromOrdId(u16);
const char *GetTokenName(u16);
const char *GetTokenNameKana(u16);

/* the name of the card or token at a location */
const char *GetCardName(s32 location) {
    if (location == LOCATION_NONE) return NULL;
    if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) {
        if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES) return GetTokenNameKana(LOCATION_CARD(location).card);
        return GetTokenName(LOCATION_CARD(location).card);
    }
    return GetCardNameFromOrdId(LOCATION_CARD(location).card);
}
