#include "global.h"
#include "structs/CardEffectArgs.h"

u16 CanTargetElementalHeroThunderGiant(struct CardEffectArgs *args, u16 target);
s32 EffectElementalHeroThunderGiant(struct CardEffectArgs *args) {
    if (!args->negated) {
        if (args->target_count == 1 && CanTargetElementalHeroThunderGiant(args, args->targets[0]))
            DestroyCard(args->player, args->targets[0], args->location);
        QueueUseOncePerTurnEffect(args->location);
    }
    return 0;
}
