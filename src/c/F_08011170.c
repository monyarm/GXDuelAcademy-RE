#include "global.h"
#include "structs/DuelField.h"

s32 F_0801231C(u32 location, u32, u32, u32);

/* the location of the player's first monster F_0801231C accepts, 255 without one */
u32 F_08011170(u32 player, u16 a) {
    s32 zone;

    for (zone = 0; zone <= 4; zone++) {
        u8 location = DUEL_FIELD->select.field[player][zone];

        if (location != 255 && F_0801231C(location, a, 1, 2)) return location;
    }
    return 255;
}
