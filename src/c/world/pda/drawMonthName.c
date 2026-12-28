#include "global.h"
#include "game/text.h"
#include "structs/TextState.h"

extern s32 calendar_month_table[];

void DrawMonthName(u32 month) {
    s32 name = calendar_month_table[month - 1];
    u16 width;

    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvas(8, 2);
    width = GetTextWidth(name);
    DrawText((64 - width) / 2, 1, TEXT_OUTLINE | 7, name);
    DrawText((64 - width) / 2, 1, 8, name);
    CopyCanvasRows(OBJ_TILE_ADDRESS(576), 0, 1);
    CopyCanvasRows(OBJ_TILE_ADDRESS(608), 1, 1);
    TextState.pixels_4bpp = 0;
}
