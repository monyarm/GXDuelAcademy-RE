#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/DuelField.h"

enum EffectHandlerStep EffectSasukeSamurai4(struct CardEffectArgs *args)
{
    if (!args->negated) {
        if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
            SetTargetSelectRequest(args->player, REQUEST_COIN_CALL, 0, 0);
            return EFFECT_HANDLER_STEP_127;
        }
        if (DUEL_FIELD->select.answers[0]) DestroyCard(args->player, args->event_value_2, args->location);
    }
    return 0;
}
