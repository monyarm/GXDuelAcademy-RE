#include "global.h"
#include "game/card_list_tiles.h"
#include "structs/TextState.h"
#include "game/text.h"
void DrawScrollBarCardName(u16 card) {
    const char *name = CardName(card);

    TextState.pixels_4bpp = 1;
    TextState.large = 0;
    InitTextCanvas(4, 2);
    DrawTextClipped(1, 3, TEXT_OUTLINE | TEXT_DARK_GRAY, name);
    DrawTextClipped(1, 3, TEXT_WHITE, name);
    CopyTextToBg(OBJ_TILE_ADDRESS(LIST_TILE_CARD_NAME), 0);
    TextState.pixels_4bpp = 0;
}
