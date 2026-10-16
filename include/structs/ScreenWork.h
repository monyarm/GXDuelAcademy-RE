#ifndef SCREEN_WORK_H
#define SCREEN_WORK_H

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
    u32 unk_18_0:16;
    u32 unk_18_16:16;
    u32 unk_1C;
    u16 unk_20_0:6;
    u16 unk_20_6:4;
    u16 unk_20_10:6;
    u8 unk_22[0x2];
    u32 unk_24_0:6;
    u32 unk_24_6:4;
    u32 unk_24_10:6;
    u32 unk_24_16:16;
    u8 unk_28_0:1;
    u8 unk_28_1:7;
    u8 unk_29[0x1];
    u16 unk_2A;
    u16 unk_2C;
    u8 unk_2E[0x1];
    u8 unk_2F;
    u8 unk_30[0xE];
    u8 unk_3E_0:7;
    u8 unk_3E_7:1;
    u8 unk_3F_0:1;
    u8 unk_3F_1:2;
    u8 unk_3F_3:5;
    u8 unk_40[0x12];
    u8 unk_52_0:4;
    u8 unk_52_4:4;
    u8 unk_53[0x1];
}; /* size 0x54 */

extern struct ScreenWork ScreenWork;

#endif
