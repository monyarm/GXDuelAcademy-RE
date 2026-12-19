#include "global.h"
#include "structs/SysState.h"

typedef s32 M2C_UNK;

typedef s8 M2C_UNK8;

typedef s16 M2C_UNK16;

typedef s32 M2C_UNK32;

extern void *SysState__vp[] asm("SysState");

s32 F_080BD608(void) {
    u8 *new_var;
    void *temp_r0;
    temp_r0 = SysState__vp[114];
    if (temp_r0 != ((void *)0)) {
        if (temp_r0) {
            new_var = (u8 *)(((s8 *)temp_r0) + 0x198);
            return (((u8)(*new_var)) >> 3) & 1;
        } else {
            new_var = (u8 *)(((s8 *)temp_r0) + 0x198);
            return (((u8)(*new_var)) >> 3) & 1;
        }
    }
    return 0;
}
