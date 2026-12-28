#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

/* not one in the mask of zones; -1 without one */
s32 FindFreeSpellTrapZone(u32 player, u32 taken) {
    u32 bit = 32;
    s32 zone;

    for (zone = 5; zone <= 9; zone++) {
        if (DUEL_FIELD->select.field[player][zone] == LOCATION_NONE && !(taken & bit)) return zone - 5;
        bit <<= 1;
    }
    return -1;
}
