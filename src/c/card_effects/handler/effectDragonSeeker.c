#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDragonSeeker(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1 && CanTargetDragonSeeker(args, args->targets[0]))
        DestroyCard(args->player, args->targets[0], args->location);
    return EFFECT_HANDLER_STEP_DONE;
}
