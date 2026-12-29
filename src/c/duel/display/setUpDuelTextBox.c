#include "global.h"
#include "structs/DuelFieldState.h"

/* the windows and the map of a box over the duel field: empty (0), or with its 18x8 tiles (2) */
void SetUpDuelTextBox(u16 mode) {
    u16 *map = BG_MAP_CELL(0, 10, 5);
    u16 tile = 192;
    s32 height = 42;
    s32 x, y;

    FastClearMemory(BG_TILE_ADDRESS(3, 0xC0), 0x1200);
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
    REG_WIN0H = WINDOW_RANGE(80, 80);
    REG_WIN0V = WINDOW_RANGE_BYTES(height - 1, height + 12);
    *(u16 *)&DuelFieldState.box_x = HALFWORD(80, height);
    REG_WIN1H = WINDOW_RANGE(80, 224);
    REG_WIN1V = WINDOW_RANGE(40, 104);
    REG_WININ =
        WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_BG1 | WINCNT_BG2 | WINCNT_BG3 | WINCNT_OBJ | WINCNT_BLD);
    REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
    REG_DISPCNT |= DISPCNT_WIN0 | DISPCNT_WIN1;
}
