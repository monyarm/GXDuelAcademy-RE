#include "global.h"
#include "tokens.h"
#include "game/duel.h"
#include "structs/MonsterRecord.h"

s32 CanPlayerSpecialSummon(u32 player);
s32 CountEmptyFieldSlots(u32 player);
u32 GetFreeTokenSlot(u32 player);

s32 SummonTokenInPosition(u32 player, u32 to_player, enum Token token, u16 defense) {
    u32 zone;
    u32 slot = GetFreeTokenSlot(player);

    if (slot == LOCATION_NONE) return 0;
    if (!CanPlayerSpecialSummon(player)) return 0;
    if (!CountEmptyFieldSlots(to_player)) return 0;
    MonsterRecord.player = player;
    MonsterRecord.zone_index = to_player;
    zone = FindFreeMonsterZone(to_player, 0);
    MonsterRecord.zone = PLACE_ZONE(zone);
    MonsterRecord.zone_player = LOCATION_U8_PLAYER(zone) % 2;
    MonsterRecord.tributes = NO_TRIBUTES;
    MonsterRecord.face_up = 1;
    MonsterRecord.defense_position = defense;
    MonsterRecord.card = token;
    MonsterRecord.location = slot;
    MonsterRecord.kind = MONSTER_RECORD_TOKEN;
    MonsterRecord.flags = SUMMON_SPECIAL;
    ProcessMonsterRecord();
    return 1;
}
