#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

u16 CanTargetElementalHeroThunderGiant(struct CardEffectArgs *args, u16 target);
enum EffectHandlerStep EffectElementalHeroThunderGiant(struct CardEffectArgs *args)
{
    if (!args->negated) {
        if (args->target_count == 1 && CanTargetElementalHeroThunderGiant(args, args->targets[0]))
            DestroyCard(args->player, args->targets[0], args->location);
        QueueUseOncePerTurnEffect(args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
