#include "global.h"

extern u8 UnkRam_020214E0;

typedef s32 M2C_UNK;

typedef s8 M2C_UNK8;

typedef s16 M2C_UNK16;

typedef s32 M2C_UNK32;

s32 F_08091D8C(u16, u16, u16);

void F_0801B8B4(void) {
    int new_var2;
    void *new_var;
    new_var = (void *)((u32)(&UnkRam_020214E0));
    if (F_08091D8C(*((u16 *)(((s8 *)((void *)((u32)(&UnkRam_020214E0)))) + 2)),
                   *((u16 *)(((s8 *)new_var) + 4)), *((u16 *)(((s8 *)new_var) + 6))) != 0) {
        new_var2 = (-0x21) & (*((u8 *)(((s8 *)((void *)((u32)(&UnkRam_020214E0)))) + 0x910)));
        *((u8 *)(((s8 *)new_var) + 0x910)) = (u8)new_var2;
    }
}
