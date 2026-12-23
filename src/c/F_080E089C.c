#include "global.h"
#include "structs/TextState.h"

s32 DrawSjisGlyph(u16 a0, s32 a1, s32 a2, u16 a3);
s32 __divsi3(s32 a0, s32 a1);
s32 __modsi3(s32 a0, s32 a1);

void F_080E089C(s32 a0, s32 a1, s32 a2, s32 a3) {
    s32 r5 = a0;
    s32 r7 = a1;
    s32 r4 = a3;
    u16 r6 = a2;

    do {
        r5 -= DrawSjisGlyph((u16)(__modsi3(r4, 10) - 0x7DB1), r5, r7, r6);
        r4 = __divsi3(r4, 10);
    } while (r4 != 0);
}
