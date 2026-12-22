#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 ConditionEarthquake(void) {
    s32 player, i;
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];
            if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
                !LOCATION_U8_CARD(location).defense_position)
                return 1;
        }
    }
    return 0;
}
