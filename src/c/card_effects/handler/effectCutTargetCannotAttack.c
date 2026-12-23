#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectCutTargetCannotAttack(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1 && CanTargetOpponentMonster(args, args->targets[0])) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->targets[0]);
        QueueActionParams3(PLAYER_ACTION(args->player, ACTION_LINK_CARD), args->location, args->targets[0],
                           3);
    }
    return 0;
}
