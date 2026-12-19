#include "global.h"

extern u8 UnkRam_020214E0;

typedef s32 M2C_UNK;

typedef s8 M2C_UNK8;

typedef s16 M2C_UNK16;

typedef s32 M2C_UNK32;

s32 F_08009E90();

void F_0801EB1C(void) {
    unsigned int new_var;
    new_var = (u32)(&UnkRam_020214E0);
    if (((*((u16 *)(((s8 *)((void *)new_var)) +
                    ((((((((((((2 & 0xFFFFFFFF) & 0xFFFFFFFF) & 0xFFFFFFFF) & 0xFFFFFFFF) & 0xFFFFFFFF) &
                           0xFFFFFFFF) &
                          0xFFFFFFFF) &
                         0xFFFFFFFF) &
                        0xFFFFFFFF) &
                       0xFFFFFFFF) &
                      0xFFFFFFFF) &
                     0xFFFFFFFF)))) == 0) ||
        (F_08009E90() != 0)) {
        new_var = (-0x21) & (*((u8 *)(((s8 *)((void *)((u32)(&UnkRam_020214E0)))) + 0x910)));
        *((u8 *)(((s8 *)((void *)((u32)(&UnkRam_020214E0)))) + 0x910)) = (u8)new_var;
    }
}
