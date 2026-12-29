#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectPoisonOfTheOldMan(struct CardEffectArgs *args)
{
    if (!args->negated && EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        switch (args->targets[0]) {
            case 0:
                GainLifePoints(args->player, 1200);
                return EFFECT_HANDLER_STEP_10;
            case 1:
                InflictDamage(OPPONENT(args->player), 800);
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
