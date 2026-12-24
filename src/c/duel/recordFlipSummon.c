#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"

void ProcessMonsterRecord(void);

void RecordFlipSummon(s32 player, s32 location) {
    u32 zone, side;

    MonsterRecord.location = location;
    MonsterRecord.card = LOCATION_CARD(location).card;
    MonsterRecord.player = player;
    MonsterRecord.unk_4_1 = LOCATION_CARD(location).zone_index;
    zone = LOCATION_CARD(location).zone_index;
    MonsterRecord.zone = zone & 127;
    side = zone >> 7 & 1;
    MonsterRecord.zone_player = side;
    MonsterRecord.unk_4_11 = 0x1FFFFF;
    MonsterRecord.unk_8_0 = 7;
    MonsterRecord.face_up = LOCATION_CARD(location).face_up;
    MonsterRecord.defense_position = LOCATION_CARD(location).defense_position;
    MonsterRecord.kind = MONSTER_RECORD_FLIP_SUMMON;
    MonsterRecord.flags = 3;
    ProcessMonsterRecord();
}
