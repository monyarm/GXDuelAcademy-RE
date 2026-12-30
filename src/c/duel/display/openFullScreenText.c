#include "global.h"
#include "structs/TextState.h"
#include "structs/DuelFieldState.h"
#include "game/outlined_text.h"

void OpenFullScreenText(const void *text) {
    DuelFieldState.scratch = 0;
    DuelFieldState.scratch_2 = 0;
    DuelFieldState.text_width = 0;
    InitTextCanvasWrap(32, 2, 1, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    if (text) {
        DrawOutlinedWrappedText(2, 2, 32, TEXT_CELL(12, 16), text);
        CopyTextToBg(OBJ_TILE_ADDRESS(0x3C0), 0);
    } else {
        FastClearMemory(OBJ_TILE_ADDRESS(0x3C0), 0x800);
    }
    DuelFieldState.flags |= FIELD_TEXT_SLIDING;
}
