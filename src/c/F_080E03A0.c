#include "global.h"

s32 F_080E00C4(s32 a0, s32 a1, u16 a2, s32 a3, s32 a4);
s32 F_080DFB34(u16 a0, s32 a1, s32 a2, u16 a3);
s32 F_080DFB58(u8 a0, s32 a1, s32 a2, u16 a3);
s32 __divsi3(s32 a0, s32 a1);
s32 __modsi3(s32 a0, s32 a1);

s32 F_080E03A0(s32 a0, s32 a1, u16 a2, s32 a3)
{
    return F_080E00C4(a0, a1, a2, a3, 0);
}

void F_080E089C(s32 a0, s32 a1, u16 a2, s32 a3);

void F_080E08DC(s32 a0, s32 a1, u16 a2, s32 a3);

void TextDrawLatinNumber(s32 a0, s32 a1, u16 a2, s32 a3, s32 a4);
