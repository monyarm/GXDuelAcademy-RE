#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectMagicalPlantMandragola(struct CardEffectArgs *args)
{
    s32 player, i;
    if (!args->negated) {
        for (player = 0; player <= 1; player++) {
            for (i = 0; i <= 9; i++) {
                u32 location = DUEL_FIELD->select.field[player][i];
                if (location != LOCATION_NONE && CallCanTarget(args, location))
                    QueueAddSpellCounter(location);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
