#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectBESCrystalCore(struct CardEffectArgs *args)
{
    if (args->target_count == 1) {
        if (CallCanTarget(args, args->targets[0])) {
            ChangeBattlePosition(args->player, args->targets[0], 0, 0);
            QueueUseOncePerTurnEffect(args->location);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
