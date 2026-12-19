#include "global.h"
#include "structs/DuelState.h"

typedef s32 M2C_UNK;

typedef s8 M2C_UNK8;

typedef s16 M2C_UNK16;

typedef s32 M2C_UNK32;

M2C_UNK F_08009FA8(u32, s32, s32);

extern u8 DuelState__u8[] asm("DuelState");

void F_0800B344(void) {
    u32 temp_r2;
    int new_var;
    int new_var2;
    new_var2 = 0x11;
    new_var = 8;
    temp_r2 = *((u32 *)(((s8 *)((void *)DuelState__u8)) + new_var));
    F_08009FA8(((u32)((0x80 & temp_r2) << 0x10)) >> 0x17, 0x7F & temp_r2, (temp_r2 >> 0x10) & 1);
    DuelState__u8[1] = (u8)((-new_var2) & DuelState__u8[1]);
}
