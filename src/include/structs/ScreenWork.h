#ifndef SCREEN_WORK_H
#define SCREEN_WORK_H

#include "structs/SpriteObject.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct ScreenWork
{
    u32 unk_0_0:4;
    s32 unk_0_4:12;
    u32 unk_0_16:16;
    u16 unk_4_0:6;
    u16 unk_4_6:4;
    u16 unk_4_10:6;
    u16 unk_6_0:9;
    u16 unk_6_9:7;
    u32 unk_8_0:12;
    u32 unk_8_12:4;
    u32 unk_8_16:16;
    u32 unk_C_0:17;
    u32 unk_C_17:1;
    u32 unk_C_18:14;
    u32 unk_10_0:12;
    u32 unk_10_12:8;
    u32 unk_10_20:12;
    u16 unk_14_0:6;
    u16 unk_14_6:4;
    u16 unk_14_10:6;
    u16 unk_16_0:16;
    struct SpriteObject unk_18[3];
}; /* size 0x54 */

extern struct ScreenWork ScreenWork;

#endif
