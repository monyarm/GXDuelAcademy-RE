#include "global.h"

#include "global.h"

void F_080E00C4(s32 a0, s32 a1, u16 a2, s32 a3, s32 a4);
s32 F_080DFB34(u16 a0, s32 a1, s32 a2, u16 a3);
s32 F_080DFB58(u8 a0, s32 a1, s32 a2, u16 a3);
s32 __divsi3(s32 a0, s32 a1);
s32 __modsi3(s32 a0, s32 a1);

void F_080E03A0(s32 a0, s32 a1, u16 a2, s32 a3);

void F_080E089C(s32 a0, s32 a1, u16 a2, s32 a3);

void F_080E08DC(s32 a0, s32 a1, u16 a2, s32 a3);

void TextDrawLatinNumber(s32 a0, s32 a1, u16 a2, s32 a3, s32 a4)
{
    u16 r7 = a2;

    while (a4 != 0) {
        a0 -= F_080DFB58((u8)(__modsi3(a3, 10) + 0x30), a0, a1, r7);
        a3 = __divsi3(a3, 10);
        a4--;
    }
}
