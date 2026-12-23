#include "global.h"
#include "game/text.h"

void F_0809BCD4(s32 a0, s32 a1, s32 a2, u32 a3) {
    s32 v0;
    F_0809BBD4();
    if (a3 != 0) {
        InitTextCanvas(16, 2);
        v0 = GetTextWidth(a3);
        DrawText(64 - v0 / 2, 2, TEXT_OUTLINE | 1, a3);
        DrawText(64 - v0 / 2, 2, 15, a3);
        CopyTextToObj((u32)&OBJ_VRAM + 25088, 0);
    }
}
