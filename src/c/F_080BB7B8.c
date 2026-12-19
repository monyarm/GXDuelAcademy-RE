#include "global.h"

extern u32 BaseMemoryAddr;

extern u32 text_113;

extern u32 text_114;

extern u32 text_115;

extern u32 text_116;

extern u32 text_118;

extern u32 text_119;

extern u32 text_120;

extern u32 text_121;

extern u32 text_122;

extern u32 text_123;

extern u8 BaseMemoryAddr__u8[] asm("BaseMemoryAddr");

s32 F_080BB7B8(u32 a0) {
    u8(*new_var)[];
    s32 v0;
    new_var = &BaseMemoryAddr__u8;
    switch (((u32)((*new_var)[(a0 << 3) + 20232] << 28)) >> 28) {
        case 0:
            v0 = &text_113;
            break;

        case 1:
            v0 = &text_114;
            break;

        case 2:
            v0 = &text_115;
            goto dummy_label_83245;
        dummy_label_83245:;
            break;

        case 3:
            v0 = &text_116;
            break;

        case 4:
            v0 = &text_118;
            break;

        case 5:
            v0 = &text_119;
            break;

        case 6:
            v0 = &text_120;
            break;

        case 7:
            v0 = &text_121;
            break;

        case 8:
            v0 = &text_122;
            break;

        case 9:
            v0 = &text_123;
            break;

        default:
            v0 = 0;
    }

    return v0;
}
