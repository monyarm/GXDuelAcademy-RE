#include "global.h"

void SetTargetSelectRequest(u32, u32, u16, u16);
void F_08026AC0(u32 a0, u8 a1, u8 a2) {
    SetTargetSelectRequest(a0, 2, a1 | (a2 << 8), 0);
}
