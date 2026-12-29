#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectAbareUshioni(struct CardEffectArgs *args)
{
    if (!args->negated) {
        if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
            QueueUseOncePerTurnEffect(args->location);
            SetTargetSelectRequest(args->player, REQUEST_COIN_CALL, 0, 0);
            return EFFECT_HANDLER_STEP_127;
        }
        if (DUEL_FIELD->select.answers[0]) InflictDamage(OPPONENT(args->player), 1000);
        else InflictDamage(args->player, 1000);
    }
    return 0;
}
