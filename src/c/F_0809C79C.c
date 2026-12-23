#include "global.h"
#include "game/text.h"

extern const u8 text_60[];
extern const u16 ui_system_debug_font_pal[];

void F_0809C79C(u32 tile, u32 color) {
    GetTextWidth(text_60);
    InitTextCanvas(28, 2);
    SET_TEXT_FONT(1, 1, 0);
    DrawText(1, 2, TEXT_OUTLINE | TEXT_UNREAD | TEXT_BLUE, text_60);
    DrawText(1, 2, TEXT_UNREAD | TEXT_WHITE, text_60);
    CopyTextToObj((u8 *)&OBJ_VRAM + tile * 32, 0);
    CopyData((u16 *)&OBJ_PLTT + color * 16, ui_system_debug_font_pal, 32);
}
