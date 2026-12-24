#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u32 OpponentHasOnlyDefenders(u32 player) {
    s32 i;

    for (i = 0; i < 5; i++) {
        u8 location = DUEL_FIELD->select.field[OPPONENT(player)][i];

        if (location != LOCATION_NONE && !LOCATION_U8_CARD(location).defense_position) return 0;
    }
    return 1;
}
