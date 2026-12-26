#include "global.h"
#include "structs/CurrentStats.h"

s32 GetCurrentLevel(u32 player, u32 zone) {
    struct CurrentStats stats;

    GetCurrentMonsterStats(player, zone, &stats, CURRENT_ATTRIBUTE | CURRENT_LEVEL);
    return stats.level;
}
