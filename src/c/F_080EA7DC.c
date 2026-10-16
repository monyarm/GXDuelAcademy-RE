#include "global.h"

extern u32 TimedDuelScreen;
extern u32 VRAM;

struct Off0 { u8 _pad0[22]; u8 m22; };
void F_080EA7DC(void) {
    s32 v0;
    s32 v1;
    s32 v2;
    v2 = (u32)&VRAM + 2304;
    v1 = 0;
    do {
        v0 = ((struct Off0 *)&TimedDuelScreen)->m22;
        F_080EA7B8(v2, (u16)F_080F24A4(((u32)v0 >> 4) + v1, (u32)(v0 << 28) >> 28));
        v2 = v2 + 192;
        v1 = v1 + 1;
    } while (v1 <= 4);
}
