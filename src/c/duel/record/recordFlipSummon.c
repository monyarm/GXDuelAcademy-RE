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
    MonsterRecord.zone_index = LOCATION_CARD(location).zone_index;
    zone = LOCATION_CARD(location).zone_index;
    MonsterRecord.zone = PLACE_ZONE(zone);
    side = HAS_BIT(zone, 7);
    MonsterRecord.zone_player = side;
    MonsterRecord.tributes = NO_TRIBUTES;
    MonsterRecord.face_up = LOCATION_CARD(location).face_up;
    MonsterRecord.defense_position = LOCATION_CARD(location).defense_position;
    MonsterRecord.kind = MONSTER_RECORD_FLIP_SUMMON;
    MonsterRecord.flags = SUMMON_PROPER | SUMMON_NORMAL;
    ProcessMonsterRecord();
}
