#include "global.h"
#include "structs/SysState.h"

struct O
{
    u8 pad[0x1D0];
    u8 *p;
};

void F_08004604(u16 a0, u16 a1) {
    struct O *s = (struct O *)&SysState;
    u8 *p = s->p;
    u32 hi;

    if (p == 0) return;
    hi = (a0 & 3) * 64;
    p[3] = (p[3] & 63) | hi;
    *(u16 *)(p + 6) = a1;
}
