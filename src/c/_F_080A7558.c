#include "global.h"
#include "structs/SysState.h"

u32 F_080A521C(void);

u32 F_080A7558(void) {
    u32 v;
    u8 *p = (u8 *)SysState.unk_1DC;
    s32 r = 0;

    v = ((u32)p[16] << 28) >> 28;
    if (v == 1) r = (u16)F_080A521C();
    else if (v == 2) r = (u16)F_080A521C();
    return r;
}
