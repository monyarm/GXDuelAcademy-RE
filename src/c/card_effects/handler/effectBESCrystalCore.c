#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectBESCrystalCore(struct CardEffectArgs *args) {
    if ((15 & args->unk_8) == 1) {
        if (CallCanTarget(args, args->target) != 0) {
            ChangeBattlePosition(args->player, args->target, 0, 0);
            F_08018850(args->location);
        }
    }
    return 0;
}
