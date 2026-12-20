#include "global.h"

void SetTargetSelectRequest(u32, u32, u16, u16);
void F_08026B74(u32 a0, u8 a1, u8 a2, u32 a3) {
    SetTargetSelectRequest(a0, 8, a1 | (a2 << 8), a3);
}
