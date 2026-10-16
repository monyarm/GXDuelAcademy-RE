#include "global.h"

extern u16 REG_BG3HOFS;

s32 F_080D1EDC(u16 a0) {
    s32 w0;
    s32 w1;
    w0 = 136 << 1;
    REG_BG3HOFS = a0 + w0;
    w1 = 136 << 1;
    return a0 + w1;
}
