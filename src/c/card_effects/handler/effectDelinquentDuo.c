#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/TargetSelect.h"

enum EffectHandlerStep EffectDelinquentDuo(struct CardEffectArgs *args)
{
    if (!args->negated && EffectContext.handler_step == 128 &&
        Duelist[OPPONENT(args->player)].hand_count != 0) {
        SetTargetSelectRequest(OPPONENT(args->player), REQUEST_DELINQUENT_DUO_DISCARD, 0, 0);
        return 127;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
