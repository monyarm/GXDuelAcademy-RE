#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDesertSunlight(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        for (i = 0; i <= 4; i++) {
            u32 location = DUEL_FIELD->select.field[args->player][i];
            if (location != LOCATION_NONE) {
                if (LOCATION_U8_CARD(location).face_up) {
                    if (!LOCATION_U8_CARD(location).defense_position)
                        ChangeBattlePosition(args->player, location, 0, 0);
                } else if (LOCATION_U8_CARD(location).defense_position) {
                    FlipFieldCard(args->player, location, 1);
                } else {
                    ChangeBattlePosition(args->player, location, 1, 1);
                }
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
