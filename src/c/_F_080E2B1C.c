#include "global.h"
#include "structs/SysState.h"

void F_080E2B1C(u16 first, u16 last) {
    u32 entries = *(u32 *)((u32)&SysState + 0x1BC);
    s32 i;
    register u16 zero asm("r0");
    u32 mask = 0x3FF;

    zero = 0;
    i = 0;
    asm("" : : "r"(i));
    for (; i < 128; i++) {
        u16 *entry = (u16 *)(entries + i * 8);
        u32 tile = entry[2] & mask;

        if (first <= tile && tile <= last) {
            *entry++ = zero;
            *entry = zero;
            entry[1] = 0xC00;
        }
        entry = (u16 *)&OAM;
        entry += i * 4;
        tile = entry[2] & mask;
        if (first <= tile && tile <= last) {
            *entry++ = zero;
            *entry = zero;
            entry[1] = 0xC00;
        }
    }
}
