#include "global.h"
#include "game/gfx.h"

/* the sprites are seen in it, the lists' backgrounds not */
void ShowPickerWindow(void) {
    u16 inside = REG_WININ;

    REG_WIN1H = WINDOW_RANGE(0, 240);
    REG_WIN1V = WINDOW_RANGE(128, 144);
    REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
    REG_WININ = (inside & 0xF) | 0x1000;
    REG_DISPCNT |= DISPCNT_WIN1;
}
