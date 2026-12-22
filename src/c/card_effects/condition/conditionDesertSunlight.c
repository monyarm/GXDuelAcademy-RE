#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionDesertSunlight(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE &&
            (!LOCATION_U8_CARD(location).defense_position || !LOCATION_U8_CARD(location).face_up))
            return 1;
    }
    return 0;
}
