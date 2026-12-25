#include "global.h"
#include "strings/text_pool.h"
#include "game/text.h"

extern const u16 ui_system_debug_font_pal[];

void DrawYouHaveMail(u32 tile, u32 color) {
    GetTextWidth(str_you_have_mail);
    InitTextCanvas(28, 2);
    SET_TEXT_FONT(1, 1, 0);
    DrawText(1, 2, TEXT_OUTLINE | TEXT_UNREAD | TEXT_BLUE, str_you_have_mail);
    DrawText(1, 2, TEXT_UNREAD | TEXT_WHITE, str_you_have_mail);
    CopyTextToObj(OBJ_TILE_ADDRESS(tile), 0);
    CopyData(OBJ_PALETTE(color), ui_system_debug_font_pal, 32);
}
