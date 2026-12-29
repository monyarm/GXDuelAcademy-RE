#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectHinoKaguTsuchi(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->player) {
        action = ACTION_PLAYER_1 | ACTION_CARD_EFFECT;
    } else {
        action = ACTION_CARD_EFFECT;
    }
    QueueActionParams(action, CARD_HINO_KAGU_TSUCHI, 1);
    return EFFECT_HANDLER_STEP_DONE;
}
