#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 CostJowgenTheSpiritualist(struct CardEffectArgs *args) {
    switch (EffectContext.cost_step) {
        case 0:
            RequestRandomDiscard(args->player, 0, 1);
            EffectContext.cost_step++;
            return 0;
        default:
            return 1;
    }
}
