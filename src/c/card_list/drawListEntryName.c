#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"
#include "structs/CardListParams.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "game/text.h"

const char *GetTokenName(u16);
const char *GetTokenNameKana(u16);
u8 F_08085404(u16 location);

/* writes the name of the card of a list entry, further right where a number stands before it */
void DrawListEntryName(u16 x, u16 y, struct CardListEntry *entry) {
    u32 card = entry->card;
    u16 location = entry->location;
    const char *name;
    u32 color;

    if (x > 3) {
        switch (CardListParams.unk_8_0) {
            case 0:
            case 8:
            case 9:
                break;
            case 7:
                x += 16;
                break;
            default:
                if (CardListParams.required_count <= 1u) break;
            case 5:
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
    color = F_08085404(location);
    DrawText(x, y, color | 0x2000, name);
    DrawText(x, y, 10, name);
}
