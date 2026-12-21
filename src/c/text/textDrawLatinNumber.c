#include "global.h"

#include "global.h"

s32 F_080DFB58(u8 a0, s32 a1, s32 a2, u16 a3);
s32 __divsi3(s32 a0, s32 a1);
s32 __modsi3(s32 a0, s32 a1);

void TextDrawLatinNumber(s32 a0, s32 a1, u16 a2, s32 a3, s32 a4) {
    u16 r7 = a2;

    while (a4 != 0) {
        a0 -= F_080DFB58((u8)(__modsi3(a3, 10) + 0x30), a0, a1, r7);
        a3 = __divsi3(a3, 10);
        a4--;
    }
}
