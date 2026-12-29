#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSetFaceDown(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1) {
        u32 target = args->targets[0];
        if (CallCanTarget(args, target)) {
            if (LOCATION_CARD(target).defense_position) FlipFieldCard(args->player, target, 0);
            else ChangeBattlePosition(args->player, target, 1, 1);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
