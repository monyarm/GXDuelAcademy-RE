#include "global.h"
#include "structs/CurrentStats.h"

s32 GetCurrentAttribute(u32 player, u32 zone) {
    struct CurrentStats stats;

    GetCurrentMonsterStats(player, zone, &stats, CURRENT_ATTRIBUTE);
    return stats.attribute;
}
