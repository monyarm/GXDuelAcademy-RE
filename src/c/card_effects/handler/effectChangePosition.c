#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by #4777; Ryu-Kishin Clown

s32 EffectChangePosition(struct CardEffectArgs *args) {
    if (args->target_count == 1) {
        if (CallCanTarget(args, args->targets[0])) ChangeBattlePosition(args->player, args->targets[0], 0, 0);
    }
    return 0;
}
