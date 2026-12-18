#include "global.h"
#include "structs/SysState.h"

void F_080A4B1C(void) {
    u32 i;
    s32 *p;
    u8 *base = (u8 *)SysState.unk_1DC;
    for (i = 0, p = (s32 *)(base + 0x4D4); i <= 3; i++)
        F_080A8164(*p++);
}
