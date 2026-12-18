#include "global.h"
#include "structs/DuelState.h"


void F_0800A334(u32 a0, u32 a1) {
    if (a0 != 0) LoadDataInWordChuncks((u32)&DuelState + 16, a0, 4);
    if (a1 != 0) LoadDataInWordChuncks((u32)&DuelState + 20, a1, 4);
    F_0800A31C((u32)(*(s32 *)&DuelState << 12) >> 25, 0, 0, 0);
    return;
}
