#include "global.h"

void F_080E45A8(s32 *a0, u16 a1) {
    u16 new_var;
    s32 v0;
    v0 = a0[3];
    new_var = *((u16 *)((s32 *)(((u8 *)a0) + v0)));
    LoadDataInWordChuncks((a1 << 5) + ((u32)(&(*((u8(*)[])(u32)&OBJ_VRAM)))), ((s32 *)(((u8 *)a0) + v0)) + 1,
                          new_var << 5);
}
