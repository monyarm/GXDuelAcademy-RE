#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectBESCrystalCore(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
        if (CallCanTarget(args, args->target)) {
            ChangeBattlePosition(args->player, args->target, 0, 0);
            F_08018850(args->location);
        }
    }
    return 0;
}
