#include "global.h"
#include "structs/DuelField.h"
#include "game/duel.h"

/* of player 0's monsters over player 1's */
s32 GetTotalAtkDifference(void) {
    s32 atk[2];
    s32 player, i;

    for (player = 0; player <= 1; player++) {
        atk[player] = 0;
        for (i = 0; i <= 4; i++) {
            u8 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE) atk[player] += LOCATION_U8_CARD(location).atk;
        }
    }
    return atk[0] - atk[1];
}
