#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/text.h"
void F_080898E0(const void *text) {
    s32 x;

    FillTileRect((u16 *)&VRAM + 1, 80, 27, 1);
    InitTextCanvas(28, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    x = (224 - GetTextWidth(text)) / 2;
    DrawText(x, 6, 0x2008, text);
    DrawText(x, 6, 7, text);
    CopyTextToBg((u8 *)&VRAM + 0x4A00, 0);
}
