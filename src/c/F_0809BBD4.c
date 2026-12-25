#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
void F_0809BBD4(const char *a, const char *b, const char *c) {
    s32 x;
    InitTextCanvas(32, 2);
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    x = 120 - GetTextWidth(a) / 2;
    DrawText(x, 2, TEXT_OUTLINE | 1, a);
    DrawText(x, 2, 15, a);
    CopyTextToObj(OBJ_TILE_ADDRESS(0x1C0), 0);
    if (b) {
        InitTextCanvas(16, 2);
        x = 64 - GetTextWidth(b) / 2;
        DrawText(x, 2, TEXT_OUTLINE | 1, b);
        DrawText(x, 2, 15, b);
        CopyTextToObj(OBJ_TILE_ADDRESS(0x290), 0);
    }
    if (c) {
        InitTextCanvas(16, 2);
        x = 64 - GetTextWidth(c) / 2;
        DrawText(x, 2, TEXT_OUTLINE | 1, c);
        DrawText(x, 2, 15, c);
        CopyTextToObj(OBJ_TILE_ADDRESS(0x2D0), 0);
    }
}
