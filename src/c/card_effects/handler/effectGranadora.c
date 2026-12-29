#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGranadora(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (args->origin) {
            case ORIGIN_GRAVEYARD:
                InflictDamage(args->player, 2000);
                break;
            case ORIGIN_MONSTER:
                GainLifePoints(args->player, 1000);
                break;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
