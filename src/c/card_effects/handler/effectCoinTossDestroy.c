#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

EffectHandlerStep16 EffectDestroyTarget(struct CardEffectArgs *args, u32 target);
EffectHandlerStep16 EffectCoinTossDestroy(struct CardEffectArgs *args, u32 target) {
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                QueueUseOncePerTurnEffect(args->location);
                SetTargetSelectRequest(args->player, REQUEST_THREE_COINS, 0, 0);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (DUEL_FIELD->select.answers[0] > 1) return EffectDestroyTarget(args, target);
                return EFFECT_HANDLER_STEP_126;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
