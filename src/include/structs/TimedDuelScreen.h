#ifndef TIMED_DUEL_SCREEN_H
#define TIMED_DUEL_SCREEN_H

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct TimedDuelScreen
{
    u8 unk_0[0xA];
    u16 unk_A_0:4;
    u16 unk_A_4:8;
    u16 unk_A_12:4;
    u16 unk_C_0:6;
    u16 unk_C_6:4;
    u16 unk_C_10:6;
    u16 unk_E_0:16;
    u8 unk_10[0x6];
    u8 unk_16_0:4;
    u8 unk_16_4:4;
    u8 unk_17_0:4;
    u8 unk_17_4:4;
    u32 unk_18_0:14;
    u32 unk_18_14:9;
    u32 unk_18_23:9;
    u8 unk_1C_0:3;
    u8 unk_1C_3:5;
    u8 unk_1D[0x1];
    u16 unk_1E_0:16;
    u32 unk_20;
    u8 unk_24[0x12];
    u8 unk_36_0:7;
    u8 unk_36_7:1;
    u8 unk_37;
    u8 unk_38[0x12];
    u8 unk_4A_0:7;
    u8 unk_4A_7:1;
    u8 unk_4B;
}; /* size 0x4C */

extern struct TimedDuelScreen TimedDuelScreen;

#endif
