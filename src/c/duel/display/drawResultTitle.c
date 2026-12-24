#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/text.h"
void DrawResultTitle(const void *text) {
    s32 x;

    FillTileRect((u16 *)&VRAM + 1, 80, 27, 1);
    InitTextCanvas(28, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    x = (224 - GetTextWidth(text)) / 2;
    DrawText(x, 6, TEXT_OUTLINE | TEXT_DARK_GRAY, text);
    DrawText(x, 6, TEXT_WHITE, text);
    CopyTextToBg((u8 *)&VRAM + 0x4A00, 0);
}
