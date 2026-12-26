#include "global.h"
#include "structs/DuelField.h"

s32 CountEmptyFieldSlots(u32 player) {
    s32 zone = 0, count = 0;

    for (; zone < 5; zone++) {
        u32 bit = MASK_BIT(zone);

        if (DUEL_FIELD->select.field[player][zone] == 255 &&
            !(DUEL_FIELD->duelist[player].blocked_monster_zones & bit))
            count++;
    }
    return count;
}
