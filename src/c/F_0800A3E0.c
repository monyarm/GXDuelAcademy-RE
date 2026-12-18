#include "global.h"
#include "structs/DuelState.h"

void F_0800A3E0(u32 a0, u32 a1) {
    s32 v0;
    v0 = *(s32 *)&DuelState;
    *(s32 *)&DuelState = v0 & 4293926911 | 160 << 8;
    ((s32 *)&DuelState)[2] = a1;
    F_0800A334(a0, 0, v0 & 4293926911 | 160 << 8, 160 << 8);
}
