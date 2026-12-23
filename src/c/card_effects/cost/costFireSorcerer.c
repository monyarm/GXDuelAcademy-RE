#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 CostFireSorcerer(struct CardEffectArgs *args) {
    switch (EffectContext.cost_step) {
        case 0:
            RequestRandomBanishFromHand(args->player, 2);
            EffectContext.cost_step++;
            return 0;
        default:
            return 1;
    }
}
