#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectBookOfTaiyou(struct CardEffectArgs *args)
{
    s32 location;
    if (!args->negated && args->target_count == 1) {
        location = args->targets[0];
        if (CallCanTarget(args, location)) ChangeBattlePosition(args->player, location, 1, 1);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
