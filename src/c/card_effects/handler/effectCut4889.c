#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut4889(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (CountOtherTributableMonsters(OPPONENT(args->player), LOCATION_NONE, TRIBUTE_FOR_EFFECT,
                                                 args->location))
                    return 0;
                RequestTribute(OPPONENT(args->player), LOCATION_NONE, TRIBUTE_FOR_EFFECT, args->location);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                return EFFECT_HANDLER_STEP_120;
        }
    }
    return 0;
}
