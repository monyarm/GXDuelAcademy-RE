#include "global.h"

extern u8 UnkRam_0200A240;

typedef s32 M2C_UNK;

typedef s8 M2C_UNK8;

typedef s16 M2C_UNK16;

typedef s32 M2C_UNK32;

void F_080034C4(void) {
    s32 temp_r0;
    s32 temp_r1;
    s32 temp_r2;
    s32 var_r0;
    u8 *new_var;
    new_var = &UnkRam_0200A240;
    if (((s32)(*((s32 *)(((s8 *)((void *)((u32)new_var))) + 0x14)))) > 0xDF) {
        temp_r2 = *((s32 *)(((s8 *)((void *)((u32)new_var))) + 0x18));
        temp_r1 = temp_r2 + 1;
        *((s32 *)(((s8 *)((void *)((u32)new_var))) + 0x18)) = temp_r1;
        var_r0 = temp_r1;
        if (temp_r1 < 0) {
            var_r0 = temp_r2 + 0x200;
        }
        temp_r0 = temp_r1 - ((var_r0 >> 9) << 9);
        *((s32 *)(((s8 *)((void *)((u32)new_var))) + 0x18)) = temp_r0;
        *((s16 *)0x04000014) = (s16)temp_r0;
    }
}
