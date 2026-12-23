#include "global.h"
#include "structs/DuelField.h"

/* the first empty spell/trap zone that is not in the mask of zones, -1 without one */
s32 F_080110DC(u32 player, u32 taken) {
    u32 bit = 1 << 5;
    s32 zone;

    for (zone = 5; zone <= 9; zone++) {
        if (DUEL_FIELD->select.field[player][zone] == 255 && !(taken & bit)) return zone - 5;
        bit <<= 1;
    }
    return -1;
}
