#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectBlockAttack(struct CardEffectArgs *args) {
    u16 target;
    if (args->negated) return 0;
    if (args->target_count != 1) return 0;
    target = args->targets[0];
    if (RevealCut4764(target)) return 0;
    if (!CanTargetBlockAttack(args, target)) return 0;
    if (LOCATION_CARD(target).defense_position) return 0;
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), target);
    ChangeBattlePosition(args->player, target, 0, 0);
    return 0;
}
