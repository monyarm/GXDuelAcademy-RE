#include "global.h"

void F_080E45F4(s32 *a0, u8 a1) {
    s32 v0;
    u16 new_var;
    v0 = a0[2];
    new_var = *((u16 *)((s32 *)(((u8 *)a0) + v0)));
    LoadDataInWordChuncks((a1 << 5) + ((u32)(&(*((u8(*)[])(u32)&OBJ_PLTT)))), ((s32 *)(((u8 *)a0) + v0)) + 1,
                          new_var << 1);
}
