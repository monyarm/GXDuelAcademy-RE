#include "global.h"
#include "structs/DuelFieldState.h"

/* the windows and the map of a box over the duel field: empty (0), or with its 18x8 tiles (2) */
void SetUpDuelTextBox(u16 mode) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0x154);
    u16 tile = 192;
    s32 height = 42;
    s32 x, y;

    FastClearMemory((u8 *)&VRAM + 0xD800, 0x1200);
    if (mode != 1) {
        for (y = 0; y < 8; y++) {
            u16 *next = map + 32;

            for (x = 0; x < 18; x++) {
                switch (mode) {
                    case 0:
                        map[x] = 0;
                        break;
                    case 2:
                        map[x] = tile++;
                        break;
                }
            }
            map = next;
        }
    }
    DuelFieldState.text_width = 0;
    REG_WIN0H = 0x5050;
    REG_WIN0V = (height + 12) | (u8)(height - 1) << 8;
    *(u16 *)&DuelFieldState.unk_20 = height << 8 | 80;
    REG_WIN1H = 0x50E0;
    REG_WIN1V = 0x2868;
    REG_WININ = 0x3E3F;
    REG_WINOUT = 63;
    REG_DISPCNT |= DISPCNT_WIN0 | DISPCNT_WIN1;
}
