#ifndef TEXT_STATE_H
#define TEXT_STATE_H

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct TextState
{
    u32 unk_0;
    u32 unk_4;
    u32 unk_8_0:10;
    u32 unk_8_10:8;
    u32 unk_8_18:14;
    u16 unk_C_0:6;
    u16 unk_C_6:10;
    u16 unk_E_0:10;
    u16 unk_E_10:6;
    u8 unk_10_0:1;
    u8 unk_10_1:7;
    u8 unk_11[0x3];
    u32 unk_14;
    u32 unk_18;
    u32 unk_1C;
    u16 unk_20;
    u16 unk_22;
    u16 unk_24_0:16;
    u16 unk_26_0:16;
    u16 unk_28_0:16;
    u16 unk_2A;
    u8 unk_2C_0:1;
    u8 unk_2C_1:7;
    u8 unk_2D[0x2];
    u8 unk_2F;
    u8 unk_30;
    u8 unk_31_0:1;
    u8 unk_31_1:7;
    u8 unk_32[0x4];
    u8 unk_36;
    u8 unk_37[0x1];
    u8 unk_38;
    u8 unk_39[0x3];
    u8 unk_3C;
    u8 unk_3D[0xEC3];
    u32 unk_F00;
    u8 unk_F04[0x5];
    u8 unk_F09_0:4;
    u8 unk_F09_4:2;
    u8 unk_F09_6:2;
    u8 unk_F0A[0x3126];
    u16 unk_4030;
    u8 unk_4032[0x2];
}; /* size 0x4034 */

extern struct TextState TextState;

#endif
