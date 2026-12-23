#include "global.h"

extern u8 yes_no_choices[];

s32 F_08000BFC(s32, s32, void *, s32, s32, s32);

void F_08000C4C(u16 a0, s32 a1, s32 a2) {
    s32 r = 0;
    if (a0 == 1) r = 1;
    F_08000BFC(2, r, yes_no_choices, 0, a1, a2);
}
