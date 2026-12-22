#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 ConditionTokenThanksgiving(void) {
    s32 player, i;
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 10; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];
            if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) return 1;
        }
    }
    return 0;
}
