#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectBookOfTaiyou(struct CardEffectArgs *args) {
    s32 v0;
    if (!args->negated && args->target_count == 1) {
        v0 = args->targets[0];
        if (CallCanTarget(args, v0)) ChangeBattlePosition(args->player, v0, 1, 1);
    }
    return 0;
}
