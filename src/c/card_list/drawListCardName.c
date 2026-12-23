#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "game/card.h"
#include "game/gfx.h"
#include "game/text.h"

u32 GetCardLimit(u32 card);

/* a card's name in a list; when a deck is built, its colour tells the limit on the card */
void DrawListCardName(u16 x, u16 y, struct CardListEntry *entry) {
    u32 card = entry->card;
    u16 limit = GetCardLimit(card);
    u16 color = 11;
    u16 outline;

    if (CardListData.unk_E188_11 == 1 && limit) color = limit + 1;
    outline = (u8)color | TEXT_OUTLINE;
    DrawText(x, y, outline, CardName(card));
    DrawText(x, y, 10, CardName(card));
}
