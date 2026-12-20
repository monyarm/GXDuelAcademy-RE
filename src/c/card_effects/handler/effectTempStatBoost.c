#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectTempStatBoost(struct CardEffectArgs *args) {
    u8 target;
    if (CARD_EFFECT_ARGS_NEGATED(args)) return 0;
    if (CARD_EFFECT_ARGS_TARGET_COUNT(args) != 1) return 0;
    target = args->target;
    if (CallCanTarget(args, target)) {
        F_0801A5BC(args->player, args->location, target, 4);
        QueueActionParam(args->player ? ACTION_PLAYER_1 | ACTION_UNK_3 : ACTION_UNK_3, target);
    }
    return 0;
}
