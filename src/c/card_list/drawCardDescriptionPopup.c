#include "global.h"
#include "game/card_list_tiles.h"
#include "structs/CardListData.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/CardListScreen.h"
extern const u32 card_desc_offsets_lookup[];
extern const char card_descriptions[];
void DrawCardDescriptionPopup(struct CardListEntry *entry) {
    char text[256];
    s32 drawn = 0;
    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(16, 64, 1, 2);
    if (CardListData.screen == LIST_SCREEN_DUEL && FormatSpecialCardDescription(entry, text)) {
        DrawText(2, 0, 7, text);
        drawn = 1;
    }
    if (!drawn) DrawText(2, 0, 7, card_descriptions + card_desc_offsets_lookup[entry->card]);
    CardListScreen.text_lines = (TextState.bottom + 7) / 8;
    CopyCanvasRows(OBJ_TILE_ADDRESS(LIST_TILE_CARD_TEXT), 0, 14);
    TextState.pixels_4bpp = 0;
    CardListScreen.unk_18E4_0 = 1;
}
