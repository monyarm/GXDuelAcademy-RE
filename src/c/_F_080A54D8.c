#include "global.h"
#include "structs/SysState.h"

void F_080A54D8(void) {
    u8 *base = (u8 *)SysState.unk_1DC;
    u32 i = 0;
    u16 mask = 0xFCFF;
    u32 *p = (u32 *)(base + 0x530);

    while (i <= 2) {
        u8 *obj = (u8 *)*p++;
        *(u16 *)(obj + 12) &= mask;
        i++;
    }
}
