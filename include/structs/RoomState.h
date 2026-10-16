#ifndef ROOM_STATE_H
#define ROOM_STATE_H

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct RoomState
{
    u32 unk_0;
    u16 unk_4;
    u16 unk_6;
    u16 unk_8;
    u16 unk_A;
    u32 unk_C_0:20;
    u32 unk_C_20:12;
    u16 unk_10;
    u16 unk_12;
    u16 unk_14;
    u16 unk_16;
    u8 unk_18[0xA];
    u16 unk_22;
    u32 unk_24;
    u8 unk_28[0x6];
    u16 unk_2E;
    u8 unk_30[0xA];
    u16 unk_3A;
    u8 unk_3C[0x4];
    u32 unk_40;
    u8 unk_44[0x6];
    u16 unk_4A;
    u8 unk_4C[0x4];
    u16 unk_50_0:16;
    u16 unk_52;
    u16 unk_54;
    u16 unk_56;
    u16 unk_58;
    u16 unk_5A;
    u8 unk_5C[0x9C];
    u16 unk_F8;
    u8 unk_FA[0x2];
}; /* size 0xFC */

extern struct RoomState RoomState;

#endif
