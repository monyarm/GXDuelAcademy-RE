#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

/* the bar at the top of the screen: filled up to unk_12 of unk_14 */
void DrawExamTimeBar(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u16 *map = (u16 *)((u8 *)&VRAM + 0xF280);
    u32 i, filled;
    u32 tile;
    s32 value = screen->unk_12 < 0 ? 0 : (u16)screen->unk_12;

    if (screen->unk_14 != 0) {
        filled = Div(value * 30, screen->unk_14);
        tile = 0xF100;
        for (i = 0; i < filled; i++) *map++ = tile;
        tile = 0xF101;
        for (; i < 30; i++) *map++ = tile;
    } else {
        tile = 0xF101;
        for (i = 0; i < 30; i++) *map++ = tile;
    }
}
