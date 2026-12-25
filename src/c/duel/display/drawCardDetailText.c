#include "global.h"
#include "structs/CardDetailScreen.h"
#include "structs/TextState.h"
#include "game/text.h"

/* scrolled to its top */
void DrawCardDetailText(const void *text) {
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    InitTextCanvasWrap(16, 62, 1, 2);
    DrawText(2, 2, TEXT_WHITE, text);
    CardDetailScreen.text_height = TextState.bottom + 2;
    CardDetailScreen.text_scroll = 0;
    CopyTextToBg(OBJ_TILE_ADDRESS(2), 8);
}
