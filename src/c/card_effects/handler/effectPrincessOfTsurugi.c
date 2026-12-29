#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectPrincessOfTsurugi(struct CardEffectArgs *args)
{
    s32 i;
    s32 count = 0;
    if (!args->negated) {
        for (i = 5; i <= 10; i++) {
            if (DUEL_FIELD->select.field[OPPONENT(args->player)][i] != LOCATION_NONE) count++;
        }
        if (count > 0) InflictDamage(OPPONENT(args->player), count * 500);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
