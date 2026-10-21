#include "global.h"

void F_080F15E4(u8 *a0, u32 a1, u32 a2, u32 a3, u32 a4, u32 a5) {
    s32 v0;
    a0[14] = 0;
    v0 = SoundNoteInit(a0, a1, a2, a5);
    a0[16] = a3;
    a0[17] = a4;
    a0[14] = v0;
}
