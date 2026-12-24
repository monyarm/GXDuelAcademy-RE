#ifndef MONSTER_RECORD_H
#define MONSTER_RECORD_H

enum MonsterRecordKind
{
    MONSTER_RECORD_FLIP_SUMMON = 2,
    MONSTER_RECORD_SPECIAL_SUMMON = 3, /* in the first free zone (RecordMonsterSummon) */
};

/* what a monster of the duel is about to do; RunMonsterRecord shows and does it */
struct MonsterRecord
{
    u16 card;
    u8 location;
    u32 player:1;
    u32 zone:7;
    u16 zone_player:1;
    u16 unk_4_1:8;
    u16 face_up:1;
    u16 defense_position:1;
    u32 unk_4_11:21;
    u8 unk_8_0:4;
    u8 unk_8_4:4;
    u8 unk_9[0x53];
    u16 flags;
    u8 active:1;
    u8 unk_5E_1:1;
    u8 kind:4; /* enum MonsterRecordKind */
    u16 step:7;
    u16 unk_5E_13:7 __attribute__((packed));
    u16 unk_60_4:8;
    u32 unk_60_12:8;
    u32 unk_60_20:12;
    u8 unk_64[4];
};
ASSERT_SIZE(MonsterRecord, 0x68);

extern struct MonsterRecord MonsterRecord;

#endif
