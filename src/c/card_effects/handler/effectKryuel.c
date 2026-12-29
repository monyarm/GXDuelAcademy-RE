#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectKryuel(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                SetTargetSelectRequest(args->player, REQUEST_COIN_CALL, 0, 0);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (DUEL_FIELD->select.answers[0])
                    DestroyCard(args->player, args->targets[0], args->location);
                return EFFECT_HANDLER_STEP_126;
        }
    }
    return 0;
}
