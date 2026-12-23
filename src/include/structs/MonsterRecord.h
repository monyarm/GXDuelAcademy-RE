#ifndef MONSTER_RECORD_H
#define MONSTER_RECORD_H

struct MonsterRecord
{
    u16 unk_0;
    u8 location;
    u32 unk_3_0:1;
    u32 unk_3_1:7;
    u16 unk_4_0:1;
    u16 unk_4_1:8;
    u16 unk_4_9:1;
    u16 unk_4_10:1;
    u32 unk_4_11:21;
    u8 unk_8_0:4;
    u8 unk_8_4:4;
    u8 unk_9[0x53];
    u16 unk_5C;
    u8 unk_5E_0:1;
    u8 unk_5E_1:1;
    u8 unk_5E_2:4;
    u16 unk_5E_6:7;
    u16 unk_5E_13:7 __attribute__((packed));
    u16 unk_60_4:8;
    u32 unk_60_12:8;
    u32 unk_60_20:12;
    u8 unk_64[4];
}; /* size 0x68 */

extern struct MonsterRecord MonsterRecord;

#endif
