#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectBlockAttack(struct CardEffectArgs *args)
{
    u16 target;
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->target_count != 1) return EFFECT_HANDLER_STEP_DONE;
    target = args->targets[0];
    if (RevealCut4764(target)) return EFFECT_HANDLER_STEP_DONE;
    if (!CanTargetBlockAttack(args, target)) return EFFECT_HANDLER_STEP_DONE;
    if (LOCATION_CARD(target).defense_position) return EFFECT_HANDLER_STEP_DONE;
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), target);
    ChangeBattlePosition(args->player, target, 0, 0);
    return EFFECT_HANDLER_STEP_DONE;
}
