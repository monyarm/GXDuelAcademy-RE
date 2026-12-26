#include "global.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"
#include "game/duel.h"

/* registers the Special Summon of a card in the first free zone of the player's field */
void RecordSpecialSummon(u32 player, u16 location, u16 defense, u16 face_up, u16 flags) {
    u32 zone;

    if (CannotBeSpecialSummoned(LOCATION_CARD(location).card) && !(flags & SUMMON_KEEP_FACE_DOWN))
        face_up = 1;
    MonsterRecord.location = location;
    MonsterRecord.card = LOCATION_CARD(location).card;
    MonsterRecord.player = player;
    MonsterRecord.zone_index = LOCATION_CARD(location).zone_index;
    zone = FindFreeMonsterZone(player, 0);
    MonsterRecord.zone = PLACE_ZONE(zone);
    MonsterRecord.zone_player = LOCATION_U8_PLAYER(zone) % 2;
    MonsterRecord.tributes = NO_TRIBUTES;
    MonsterRecord.face_up = face_up;
    MonsterRecord.defense_position = defense;
    MonsterRecord.kind = MONSTER_RECORD_SPECIAL_SUMMON;
    MonsterRecord.flags = flags | SUMMON_SPECIAL;
    ProcessMonsterRecord();
}
