#include "global.h"
#include "game/text.h"
#include "structs/TextState.h"

extern s32 calendar_month_table[];

void DrawMonthName(u32 a0) {
    s32 v0;
    u16 v1;
    u8 *p0;
    v0 = calendar_month_table[a0 - 1];
    p0 = (u8 *)&TextState;
    p0[8] = 2 | p0[8];
    p0[44] = 1 | p0[44];
    InitTextCanvas(8, 2);
    v1 = GetTextWidth(v0);
    DrawText((64 - v1) / 2, 1, TEXT_OUTLINE | 7, v0);
    DrawText((64 - v1) / 2, 1, 8, v0);
    CopyCanvasRows((u32)&OBJ_VRAM + 18432, 0, 1);
    CopyCanvasRows((u32)&OBJ_VRAM + 19456, 1, 1);
    TextState.pixels_4bpp = 0;
}
