#include "global.h"
#include "structs/CurrentStats.h"

u32 GetCurrentAtk(u32 player, u32 zone) {
    struct CurrentStats stats;

    GetCurrentMonsterStats(player, zone, &stats, CURRENT_ATK);
    return stats.atk;
}
