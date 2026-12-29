#include "global.h"
#include "structs/CurrentStats.h"
#include "game/duel.h"

s32 GetCardLocationAtSlot(u32 player, enum Zone zone, u32 index);

void GetCurrentMonsterStats(u32 player, u32 zone, struct CurrentStats *stats, CurrentStat16 which) {
    s32 location = GetCardLocationAtSlot(player, ZONE_MONSTER, zone);

    if (location != LOCATION_NONE) GetCurrentStats((u8)location, stats, which);
}
