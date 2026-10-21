#include "global.h"

void F_08026970(u32, u32, u16, u16);
void F_08026AC0(u32 a0, u8 a1, u8 a2) {
    F_08026970(a0, 2, a1 | (a2 << 8), 0);
}
