#include "global.h"
#include "structs/CardListData.h"
#include "structs/TextState.h"
#include "game/card_list_tiles.h"
#include "game/text.h"
#include "structs/CardListScreen.h"

extern const u16 card_total_number;
void FastClearMemory(void *dst, u32 size);
void SetListRowHBlank(u16 on, u16 name_width);

/* a name that is too wide scrolls */
void DrawEntryName(struct CardListEntry *entry) {
    u32 card = entry->card;

    if (CardListScreen.name_scrolls) FastClearMemory(&CardListScreen.bg_maps[2][16], 128);
    TextState.large = 1;
    InitTextCanvasClip(CHOSEN_NAME_WIDTH, 2, 1, 12);
    if (card <= card_total_number && card != 0) {
        const char *name = CardName(card);
        u16 width;

        CardListScreen.draw_entry(1, 2, entry);
        width = GetTextWidth(name);
        if (width > 189) SetListRowHBlank(1, width / 8u + 6);
        else SetListRowHBlank(0, 0);
    }
    CopyTextToBg(BG_TILE_ADDRESS(2, CHOSEN_NAME_TILE), 0);
}
