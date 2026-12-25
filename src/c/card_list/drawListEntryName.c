#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"
#include "structs/CardListParams.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "game/text.h"

const char *GetTokenName(u16);
const char *GetTokenNameKana(u16);
u8 GetCardPileColor(u16 location);

/* further right where a number stands before it */
void DrawListEntryName(u16 x, u16 y, struct CardListEntry *entry) {
    u32 card = entry->card;
    u16 location = entry->location;
    const char *name;
    u32 color;

    if (x > 3) {
        switch (CardListParams.purpose) {
            case LIST_SHOWN:
            case LIST_ADD_COUNTERS:
            case LIST_REMOVE_COUNTERS:
                break;
            case LIST_PUT_IN_ORDER:
                x += 16;
                break;
            default:
                if (CardListParams.required_count <= 1u) break;
            case LIST_CHOOSE_TRIBUTES:
                x += 8;
                break;
        }
    }
    if (IS_TOKEN_SLOT((u16)LOCATION_SLOT(location))) {
        name = GetTokenName(LOCATION_CARD(location).card);
        if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES) name = GetTokenNameKana(LOCATION_CARD(location).card);
    } else {
        name = CardName(card);
    }
    color = GetCardPileColor(location);
    DrawText(x, y, color | 0x2000, name);
    DrawText(x, y, 10, name);
}
