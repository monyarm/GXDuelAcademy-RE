#include "global.h"

void F_080E6C4C(u32, u32);
void F_080E6CAC(u32, u32);

s32 EventCard(u8 *a0) {
    u16 v = *(u16 *)a0;
    s32 top = v >> 15;
    u16 id = v & 0x7FFF;
    u16 val = *(u16 *)(a0 + 2);
    if (top == 1) F_080E6CAC(id, val);
    else F_080E6C4C(id, val);
    return 1;
}
