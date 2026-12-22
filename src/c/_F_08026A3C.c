#include "global.h"

void SetTargetSelectRequest(u32, u32, u16, u16);

void F_08026A3C(u32 a0, u32 a1, u16 a2, u16 a3) {
    u16 f;

    f = (a2 != 0);
    if (a3 != 0) f |= 2;
    SetTargetSelectRequest(a0, 1, (u8)a1 | 0xFF00, f);
}
