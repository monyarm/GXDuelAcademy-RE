#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"

s32 CannotBeSpecialSummoned(u16 card);
void ProcessMonsterRecord(void);

void RecordSpecialSummonAskPosition(u32 player, u16 location, u16 face_up, SummonFlags16 flags) {
    if (CannotBeSpecialSummoned(LOCATION_CARD(location).card)) face_up = 1;
    MonsterRecord.location = location;
    MonsterRecord.card = LOCATION_CARD(location).card;
    MonsterRecord.player = player;
    MonsterRecord.zone_index = LOCATION_CARD(location).zone_index;
    MonsterRecord.tributes = NO_TRIBUTES;
    MonsterRecord.face_up = face_up;
    MonsterRecord.defense_position = 0;
    MonsterRecord.kind = MONSTER_RECORD_SPECIAL_SUMMON_ASK_POSITION;
    MonsterRecord.flags = flags | SUMMON_SPECIAL;
    ProcessMonsterRecord();
}
