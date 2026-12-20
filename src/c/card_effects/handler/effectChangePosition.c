#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by #4777; Ryu-Kishin Clown

s32 EffectChangePosition(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
        if (CallCanTarget(args, args->target)) ChangeBattlePosition(args->player, args->target, 0, 0);
    }
    return 0;
}
