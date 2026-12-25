#include "global.h"
#include "structs/TextState.h"
#include "structs/DuelFieldState.h"
#include "game/text.h"

void OpenFullScreenText(const void *text) {
    DuelFieldState.scratch = 0;
    DuelFieldState.scratch_2 = 0;
    ((u16 *)&DuelFieldState)[15] = 0;
    InitTextCanvasWrap(32, 2, 1, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    if (text) {
        DrawOutlinedWrappedText(2, 2, 32, 16 << 8 | 12, text);
        CopyTextToBg((u8 *)&OBJ_VRAM + 0x7800, 0);
    } else {
        FastClearMemory((u8 *)&OBJ_VRAM + 0x7800, 0x800);
    }
    DuelFieldState.flags |= FIELD_TEXT_SLIDING;
}
