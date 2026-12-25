#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/text.h"
void DrawResultTitle(const void *text) {
    s32 x;

    FillTileRect(BG_MAP_CELL(0, 1, 0), 80, 27, 1);
    InitTextCanvas(28, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    x = (224 - GetTextWidth(text)) / 2;
    DrawText(x, 6, TEXT_OUTLINE | TEXT_DARK_GRAY, text);
    DrawText(x, 6, TEXT_WHITE, text);
    CopyTextToBg(BG_TILE_ADDRESS(1, 0x50), 0);
}
