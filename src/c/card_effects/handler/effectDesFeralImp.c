#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDesFeralImp(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1 && CanTargetDesFeralImp(args, args->targets[0])) {
        ReturnCardToDeck(args->player, args->targets[0], 1, LOCATION_CARD(args->location).card);
        QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
    }
    return EFFECT_HANDLER_STEP_DONE;
}
