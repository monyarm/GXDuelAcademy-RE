#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "game/gfx.h"
#include "game/text.h"

/* a card's name in the trunk's list, right of its mark except in the first column */
void DrawTrunkCardName(u16 x, u16 y, struct CardListEntry *entry) {
    u32 card = entry->card;

    if (x > 3) x += 13;
    DrawText(x, y, TEXT_OUTLINE | 11, CardName(card));
    DrawText(x, y, 10, CardName(card));
}
