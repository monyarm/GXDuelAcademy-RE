#ifndef MONSTER_RECORD_H
#define MONSTER_RECORD_H

enum MonsterRecordKind
{
    MONSTER_RECORD_NORMAL_SUMMON = 1,
    MONSTER_RECORD_FLIP_SUMMON = 2,
    MONSTER_RECORD_SPECIAL_SUMMON = 3,
    MONSTER_RECORD_SPECIAL_SUMMON_ASK_POSITION = 4,
    MONSTER_RECORD_SPECIAL_SUMMON_WITH_TRIBUTES = 5,
    MONSTER_RECORD_TOKEN = 7,
    MONSTER_RECORD_TOKEN_ASK_POSITION = 8,
};

/* what a monster of the duel is about to do; RunMonsterRecord shows and does it */
struct MonsterRecord
{
    u16 card;
    u8 location;
    u32 player:1;
    u32 zone:8 __attribute__((packed)); /* the index of the zone it goes to */
    u32 zone_index:8;                   /* of the card; for a Token the player whose field it goes to */
    u32 face_up:1;
    u32 defense_position:1;
    u32 tributes:25 __attribute__((packed)); /* up to three locations, LOCATION_NONE where there is none;
                                                a bit above them banishes the cards instead */
    u8 unused_8_4:4;
    u8 unused_9[0x53];
    u16 flags;
    u8 active:1;
    u8 from_link:1; /* the other GBA carries it out */
    enum MonsterRecordKind kind:4;
    u16 step:7;
    u16 finish_step:7 __attribute__((packed)); /* of FinishSummon */
    u16 unused_60_4:8;
    u32 unused_60_12:8;
    u32 unused_60_20:12;
    u8 unused_64[4];
};
ASSERT_SIZE(MonsterRecord, 0x68);

#define NO_TRIBUTES 0xFFFFFF
/* or-ed to those of one or two; a Special Summon also banishes them (the Dragon Cannons) */
#define NO_THIRD_TRIBUTE 0xFFFF0000

extern struct MonsterRecord MonsterRecord;

#endif
