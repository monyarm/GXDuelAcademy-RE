#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectTempStatBoost(struct CardEffectArgs *args)
{
    u8 target;
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->target_count != 1) return EFFECT_HANDLER_STEP_DONE;
    target = args->targets[0];
    if (CallCanTarget(args, target)) {
        QueueLinkCardOrZone(args->player, args->location, target, CARD_LINK_THIS_TURN);
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), target);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
