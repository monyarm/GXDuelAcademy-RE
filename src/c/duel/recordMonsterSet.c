#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"

s32 CannotBeSpecialSummoned(u16 card);
void ProcessMonsterRecord(void);

/* records the monster at a location as set by a player */
void RecordMonsterSet(u32 player, u16 location, u16 a2, u16 kind) {
    if (CannotBeSpecialSummoned(LOCATION_CARD(location).card)) a2 = 1;
    MonsterRecord.location = location;
    MonsterRecord.card = LOCATION_CARD(location).card;
    MonsterRecord.player = player;
    MonsterRecord.unk_4_1 = LOCATION_CARD(location).zone_index;
    MonsterRecord.unk_4_11 = 0x1FFFFF;
    MonsterRecord.unk_8_0 = 7;
    MonsterRecord.face_up = a2;
    MonsterRecord.defense_position = 0;
    MonsterRecord.unk_5E_2 = 4;
    MonsterRecord.unk_5C = kind | 4;
    ProcessMonsterRecord();
}
