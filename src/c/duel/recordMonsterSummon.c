#include "global.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"
#include "game/duel.h"

/* registers the Special Summon of a card in the first free zone of the player's field; flag 32: also when the card
   may not be summoned face-down */
void RecordMonsterSummon(u32 player, u16 location, u16 defense, u16 face_up, u16 flags) {
    u32 zone;

    if (CannotBeSpecialSummoned(LOCATION_CARD(location).card) && !(flags & 32)) face_up = 1;
    MonsterRecord.location = location;
    MonsterRecord.card = LOCATION_CARD(location).card;
    MonsterRecord.player = player;
    MonsterRecord.unk_4_1 = LOCATION_CARD(location).zone_index;
    zone = FindFreeMonsterZone(player, 0);
    MonsterRecord.zone = zone & 0x7F;
    MonsterRecord.zone_player = (zone >> 7) % 2;
    MonsterRecord.unk_4_11 = 0x1FFFFF;
    MonsterRecord.unk_8_0 = 7;
    MonsterRecord.face_up = face_up;
    MonsterRecord.defense_position = defense;
    MonsterRecord.kind = MONSTER_RECORD_SPECIAL_SUMMON;
    MonsterRecord.flags = flags | 4;
    ProcessMonsterRecord();
}
