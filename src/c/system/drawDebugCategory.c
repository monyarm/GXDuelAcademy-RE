#include "global.h"
#include "game/text.h"

extern const char *const debug_categories_table[];

void DrawDebugCategory(u32 category) {
    InitTextCanvas(16, 4);
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(0, 0, TEXT_WHITE, debug_categories_table[category]);
    CopyTextToObj(OBJ_TILE_ADDRESS(0x190), 0);
}
