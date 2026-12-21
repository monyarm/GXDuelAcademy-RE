#include "global.h"
#include "structs/DuelState.h"

void F_0800A3E0(u32 a0, u32 a1) {
    u32 state;

    state = (*(u32 *)&DuelState & ~(0x7F << 13)) | (5 << 13);
    *(u32 *)&DuelState = state;
    ((u32 *)&DuelState)[2] = a1;
    F_0800A334(a0, 0, state, 5 << 13);
}
