#include "global.h"
#include "structs/DuelField.h"
#include "game/duel.h"
u16 CardMatchesFilter(u32 location, u32, u32, u32);

/* counts the player's monsters of a type, except for one of them */
s32 F_08010CDC(u32 player, u32 race, u32 except) {
    s32 count = 0, i;

    for (i = 0; i <= 4; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE && location != except && CardMatchesFilter(location, 0, 1, 14) &&
            LOCATION_U8_CARD(location).race == race)
            count++;
    }
    return count;
}
