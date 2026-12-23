#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectBESCrystalCore(struct CardEffectArgs *args) {
    if (args->target_count == 1) {
        if (CallCanTarget(args, args->targets[0])) {
            ChangeBattlePosition(args->player, args->targets[0], 0, 0);
            F_08018850(args->location);
        }
    }
    return 0;
}
