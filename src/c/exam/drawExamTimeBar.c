#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

/* the bar at the top of the screen */
void DrawExamTimeBar(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u16 *map = (u16 *)((u8 *)&VRAM + 0xF280);
    u32 i, filled;
    u32 tile;
    s32 value = screen->time_left < 0 ? 0 : (u16)screen->time_left;

    if (screen->time_limit != 0) {
        filled = Div(value * 30, screen->time_limit);
        tile = 0xF100;
        for (i = 0; i < filled; i++) *map++ = tile;
        tile = 0xF101;
        for (; i < 30; i++) *map++ = tile;
    } else {
        tile = 0xF101;
        for (i = 0; i < 30; i++) *map++ = tile;
    }
}
