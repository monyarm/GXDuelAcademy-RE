#include "global.h"

void F_0809BCD4(s32 a0, s32 a1, s32 a2, u32 a3) {
    s32 v0;
    F_0809BBD4();
    if (a3 != 0) {
        F_080DEE70(16, 2);
        v0 = GetTextWidth(a3);
        F_080E03B8(64 - v0 / 2, 2, 8193, a3);
        F_080E03B8(64 - v0 / 2, 2, 15, a3);
        F_080E0EA4((u32)&OBJ_VRAM + 25088, 0);
    }
}
