#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectBookOfTaiyou(struct CardEffectArgs *args) {
    s32 location;
    if (!args->negated && args->target_count == 1) {
        location = args->targets[0];
        if (CallCanTarget(args, location)) ChangeBattlePosition(args->player, location, 1, 1);
    }
    return 0;
}
