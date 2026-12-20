#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by #4777; Ryu-Kishin Clown

s32 EffectChangePosition(struct CardEffectArgs *args) {
    if (FIELD(args->unk_8, 0, 4) == 1) {
        if (CallCanTarget(args, args->target) != 0) ChangeBattlePosition(args->player, args->target, 0, 0);
    }
    return 0;
}
