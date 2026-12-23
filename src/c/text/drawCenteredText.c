#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
void DrawCenteredText(u16 shadowed, u16 x, u16 y, const char *text, u16 color, u16 color2) {
    u16 width = GetTextWidth(text);
    if (shadowed) {
        s32 left = x - width / 2;
        DrawText(left, y, (u8)color | TEXT_OUTLINE, text);
        DrawText(left, y, color2, text);
    } else {
        DrawText(x - width / 2, y, color, text);
    }
}
void F_080C4900(void) {}
