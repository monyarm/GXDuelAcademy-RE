#include "global.h"
#include "structs/CurrentStats.h"

u32 GetCurrentDef(u32 player, u32 zone) {
    struct CurrentStats stats;

    GetCurrentMonsterStats(player, zone, &stats, CURRENT_DEF);
    return stats.def;
}
