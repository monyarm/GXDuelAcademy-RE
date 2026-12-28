#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"

/* not blocked and not in the mask; -1 without one */
s32 FindFreeMonsterZone(u32 player, u32 skip) {
    u32 bit = 1;
    s32 i = 0;

    for (; i < 5; i++) {
        if (DUEL_FIELD->select.field[player][i] == LOCATION_NONE && !(skip & bit) &&
            !HAS_BIT(Duelist[player].blocked_monster_zones, i))
            return i;
        bit <<= 1;
    }
    return -1;
}
