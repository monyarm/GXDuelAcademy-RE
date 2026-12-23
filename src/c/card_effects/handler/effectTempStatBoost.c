#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectTempStatBoost(struct CardEffectArgs *args) {
    u8 target;
    if (args->negated) return 0;
    if (args->target_count != 1) return 0;
    target = args->targets[0];
    if (CallCanTarget(args, target)) {
        QueueLinkCardOrZone(args->player, args->location, target, 4);
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), target);
    }
    return 0;
}
