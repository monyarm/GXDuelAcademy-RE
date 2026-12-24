// compiler: agbcc
#include "global.h"

void EnablePdaWindow(void) {
    s32 v0;
    volatile u16 *p0;
    p0 = (u16 *)&REG_WININ;
    v0 = *p0;
    REG_WIN1H = 240;
    REG_WIN1V = 32912;
    REG_WINOUT = 63;
    *p0 = 15 & v0 | 128 << 5;
    REG_DISPCNT = REG_DISPCNT | 128 << 7;
}
