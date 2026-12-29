#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectStopDefense(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1) {
        u16 target = args->targets[0];
        if (!RevealCut4764(target) && CanTargetDefenseMonster(args, target) &&
            LOCATION_CARD(target).defense_position) {
            if (LOCATION_CARD(target).face_up) ChangeBattlePosition(args->player, target, 0, 0);
            else ChangeBattlePosition(args->player, target, 1, 1);
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), target);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
