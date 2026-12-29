#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// name: low confidence, shared by #4777; Ryu-Kishin Clown

enum EffectHandlerStep EffectChangePosition(struct CardEffectArgs *args)
{
    if (args->target_count == 1) {
        if (CallCanTarget(args, args->targets[0])) ChangeBattlePosition(args->player, args->targets[0], 0, 0);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
