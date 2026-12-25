#include "global.h"

void HidePickerWindow(void) {
    *(u16 *)&REG_WIN1H = 0;
    *(u16 *)&REG_WIN1V = 0;
    *(u16 *)&REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
    REG_WININ &= 0xF;
    REG_DISPCNT &= ~DISPCNT_WIN1;
}
