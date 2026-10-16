#ifndef DUEL_SETTINGS_H
#define DUEL_SETTINGS_H

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct DuelSettings
{
    u32 unk_0_0:16;
    u32 unk_0_16:1;
    u32 unk_0_17:1;
    u32 unk_0_18:1;
    u32 unk_0_19:1;
    u32 unk_0_20:2;
    u32 unk_0_22:1;
    u32 unk_0_23:9;
    u8 unk_4[0xC];
    u16 unk_10_0:1;
    u16 unk_10_1:8;
    u16 unk_10_9:7;
    u16 unk_12;
    u16 unk_14;
    u8 unk_16[0x15];
    u8 unk_2B;
    u8 unk_2C_0:7;
    u8 unk_2C_7:1;
    u8 unk_2D_0:8;
    u8 unk_2E[0x6];
    u32 unk_34_0:1;
    u32 unk_34_1:31;
    u16 unk_38_0:1;
    u16 unk_38_1:1;
    u16 unk_38_2:14;
    u8 unk_3A[0x6];
    u16 unk_40;
    u16 unk_42;
    u16 unk_44;
    u8 unk_46_0:7;
    u8 unk_46_7:1;
    u8 unk_47[0x1];
    u16 unk_48;
    u8 unk_4A_0:1;
    u8 unk_4A_1:7;
    u8 unk_4B[0x1];
    u16 unk_4C;
    u8 unk_4E;
    u8 unk_4F[0x1];
    u32 unk_50_0:9;
    u32 unk_50_9:8;
    u32 unk_50_17:15;
    u8 unk_54_0:1;
    u8 unk_54_1:7;
    u8 unk_55[0x1];
    u16 unk_56_0:8;
    u16 unk_56_8:8;
    u16 unk_58_0:8;
    u16 unk_58_8:8;
    u8 unk_5A_0:4;
    u8 unk_5A_4:4;
    u8 unk_5B[0x1];
    u32 unk_5C;
    u8 unk_60;
    u8 unk_61;
    u8 unk_62_0:8;
    u8 unk_63[0x20C1];
    u32 unk_2124_0:15;
    u32 unk_2124_15:8;
    u32 unk_2124_23:9;
    u32 unk_2128_0:15;
    u32 unk_2128_15:8;
    u32 unk_2128_23:9;
    u8 unk_212C[0x30];
    u32 unk_215C_0:9;
    u32 unk_215C_9:8;
    u32 unk_215C_17:15;
    u8 unk_2160[0x19C];
    u32 unk_22FC_0:12;
    u32 unk_22FC_12:8;
    u32 unk_22FC_20:12;
}; /* size 0x2300 */

extern struct DuelSettings DuelSettings;

#endif
