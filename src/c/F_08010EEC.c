#include "global.h"
#include "structs/DuelField.h"

u16 CardMatchesFilter(u32 location, u32, u32, u32);
s32 F_0801231C(u32 location, u32, u32, u32);

s32 F_08010EEC(u32 player, u16 a1) {
    s32 zone, count = 0;

    for (zone = 0; zone < 5; zone++) {
        u32 location = DUEL_FIELD->select.field[player][zone];

        if (CardMatchesFilter(location, 0, 1, 14) && F_0801231C(location, a1, 1, 2)) count++;
    }
    return count;
}
