#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectEarthquake(struct CardEffectArgs *args)
{
    s32 player, i;
    if (!args->negated) {
        for (player = 0; player <= 1; player++) {
            for (i = 0; i <= 4; i++) {
                u8 location = DUEL_FIELD->select.field[player][i];
                if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
                    !LOCATION_U8_CARD(location).defense_position)
                    ChangeBattlePosition(args->player, location, 0, 0);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
