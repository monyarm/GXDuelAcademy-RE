#include "global.h"
#include "structs/Tutorial.h"

void FastClearMemory(void *dst, u32 size);

/* sets up the tutorial's text box: its map cells (0 none, 2 the text canvas) and the windows around it */
void SetUpTutorialTextBox(u16 mode) {
    u16 *map = BG_MAP_CELL(3, 10, 5);
    u16 tile = 256;
    u32 y = 42;
    s32 row, i;

    FastClearMemory(BG_TILE_ADDRESS(1, 0x100), 0x1200);
    if (mode != 1) {
        for (row = 0; row < 8; row++) {
            for (i = 0; i < 18; i++) {
                switch (mode) {
                    case 0:
                        map[i] = 0;
                        break;
                    case 2:
                        map[i] = MAP_TILE(tile++, 15);
                        break;
                }
            }
            map += 32;
        }
    }
    Tutorial.text_end = 0;
    REG_WIN0H = WINDOW_RANGE(80, 80);
    REG_WIN0V = WINDOW_RANGE_BYTES(y - 1, y + 14);
    Tutorial.revealed = HALFWORD(80, y);
    REG_WIN1H = WINDOW_RANGE(80, 224);
    REG_WIN1V = WINDOW_RANGE(40, 104);
    REG_WININ =
        WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_BG0 | WINCNT_BG2 | WINCNT_BG3 | WINCNT_OBJ | WINCNT_BLD);
    REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
    REG_DISPCNT |= DISPCNT_WIN0 | DISPCNT_WIN1;
}
