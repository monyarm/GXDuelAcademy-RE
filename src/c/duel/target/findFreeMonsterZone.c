#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"

/* the first monster zone that is empty, not blocked and not in the mask, or -1 */
s32 FindFreeMonsterZone(u32 player, u32 skip) {
    u32 bit = 1;
    s32 i = 0;

    for (; i < 5; i++) {
        if (DUEL_FIELD->select.field[player][i] == 255 && !(skip & bit) &&
            !((Duelist[player].blocked_monster_zones >> i) & 1))
            return i;
        bit <<= 1;
    }
    return -1;
}
