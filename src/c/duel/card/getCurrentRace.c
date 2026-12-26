#include "global.h"
#include "structs/CurrentStats.h"

s32 GetCurrentRace(u32 player, u32 zone) {
    struct CurrentStats stats;

    GetCurrentMonsterStats(player, zone, &stats, CURRENT_RACE);
    return stats.race;
}
