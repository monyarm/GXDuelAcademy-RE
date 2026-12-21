#include "global.h"
#include "structs/DuelState.h"

void F_0800A408(u32 a0, u32 a1) {
    s32 v0;
    v0 = *(s32 *)&DuelState;
    *(s32 *)&DuelState = v0 & 4293926911 | 224 << 8;
    DuelState.unk_C = a0;
    F_0800A334(0, a1, v0 & 4293926911 | 224 << 8, 224 << 8);
}
