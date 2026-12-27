// compiler: agbcc
#include "global.h"

void BeginPasswordCardReveal(void) {
    *(s16 *)&REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
    *(s16 *)&REG_WININ = WINCNT_BG0 | WINCNT_BG1 | WINCNT_BG3 | WINCNT_OBJ | WINCNT_BLD;
    *(s16 *)&REG_WIN0V = WINDOW_RANGE(0, 160);
    *(s16 *)&REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_DISPCNT |= DISPCNT_BG2 | DISPCNT_WIN0;
}
