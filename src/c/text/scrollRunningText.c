#include "global.h"
#include "structs/ScreenWork.h"

/* moves the text by a pixel, and draws its next column each 8 of them; it comes again after a gap of 5 columns */
void ScrollRunningText(void) {
    u8 line = ACTIVATION_SETTING_SCREEN->name_scroll + 48;

    if ((line & 7) == 0) {
        u8 x = (line >> 3) + 25;
        u8 column;
        u16 *dst;
        u32 tile;

        if (x > 31) x -= 32;
        column = ACTIVATION_SETTING_SCREEN->name_column + 25;
        if (column >= ACTIVATION_SETTING_SCREEN->name_width + 5) {
            s32 left = column - 5;

            column = left - ACTIVATION_SETTING_SCREEN->name_width;
        }
        dst = (u16 *)((u8 *)&VRAM + 0xC00) + x;
        tile = (column + 1) & 0x1FF;
        if (column > ACTIVATION_SETTING_SCREEN->name_width) {
            *dst = 0;
            ((u16 *)((u8 *)&VRAM + 0xC40))[x] = 0;
        } else {
            *dst = tile;
            ((u16 *)((u8 *)&VRAM + 0xC40))[x] = tile + 64;
        }
        if (++ACTIVATION_SETTING_SCREEN->name_column >= ACTIVATION_SETTING_SCREEN->name_width + 5)
            ACTIVATION_SETTING_SCREEN->name_column = 0;
    }
    REG_BG1HOFS = ++ACTIVATION_SETTING_SCREEN->name_scroll;
}
