#ifndef PDA_SCREEN_H
#define PDA_SCREEN_H

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct PdaScreen
{
    u32 unk_0_0:15;
    u32 unk_0_15:6;
    u32 unk_0_21:11;
    u16 unk_4_0:16;
    u16 unk_6;
    u16 unk_8;
    u16 unk_A;
    u16 unk_C;
    u16 unk_E;
    u8 unk_10_0:4;
    u8 unk_10_4:4;
    u8 unk_11[0x1];
    u16 unk_12;
    u32 unk_14;
    u8 unk_18[0x8];
    u8 unk_20_0:2;
    u8 unk_20_2:6;
    u8 unk_21[0xF];
    u8 unk_30_0:3;
    u8 unk_30_3:5;
    u8 unk_31[0x1];
    u16 unk_32;
    u16 unk_34;
    u8 unk_36[0xA];
    u16 unk_40;
    u8 unk_42[0xE];
    u32 unk_50;
    u16 unk_54;
    u8 unk_56;
    u8 unk_57_0:8;
    u8 unk_58_0:2;
    u8 unk_58_2:6;
    u8 unk_59[0x7];
    u8 unk_60;
    u8 unk_61_0:1;
    u8 unk_61_1:7;
    u16 unk_62_0:16;
    u8 unk_64[0xC];
    u32 unk_70_0:3;
    u32 unk_70_3:14;
    u32 unk_70_17:15;
    u16 unk_74;
    u16 unk_76;
    u16 unk_78;
    u8 unk_7A[0x2];
    u32 unk_7C;
    u32 unk_80;
    u32 unk_84;
    u32 unk_88;
    u32 unk_8C;
    u32 unk_90;
    u32 unk_94;
    u32 unk_98;
}; /* size 0x9C */

extern struct PdaScreen PdaScreen;

#endif
