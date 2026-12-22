#include "global.h"
#include "structs/SysState.h"
void F_080A8164(u32);
void F_080A553C(void) {
    u32 i;
    u32 *p;
    u8 *base = (u8 *)SysState.unk_1DC;
    for (i = 0, p = (u32 *)(base + 0x530); i <= 2; i++) F_080A8164(*p++);
}
asm(".hword 0x4770");
asm(".hword 0x0000");
