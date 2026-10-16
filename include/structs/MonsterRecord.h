#ifndef MONSTER_RECORD_H
#define MONSTER_RECORD_H

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct MonsterRecord
{
    u16 unk_0;
    u8 unk_2_0:7;
    u8 unk_2_7:1;
    u8 unk_3_0:1;
    u8 unk_3_1:7;
    u32 unk_4_0:11;
    u32 unk_4_11:21;
    u8 unk_8_0:4;
    u8 unk_8_4:4;
    u8 unk_9[0x53];
    u16 unk_5C;
    u16 unk_5E_0:6;
    u16 unk_5E_6:7;
    u16 unk_5E_13:3;
    u32 unk_60_0:12;
    u32 unk_60_12:8;
    u32 unk_60_20:12;
}; /* size 0x64 */

extern struct MonsterRecord MonsterRecord;

#endif
