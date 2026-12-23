#include "global.h"

s32 GetOriginalAtk(u32 a0) {
    s32 sp0;
    sp0 = 0;
    F_08011C10(a0, &sp0, 0);
    return sp0;
}
