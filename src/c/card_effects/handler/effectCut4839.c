#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectCut4839(struct CardEffectArgs *args) {
    s32 i;
    if (!args->negated && args->target_count == 3) {
        for (i = 0; i < args->target_count; i++) {
            if (!GetMonsterCardNumber(args->targets[i], 0)) return 0;
        }
        for (i = 0; i < args->target_count; i++) {
        }
    }
    return 0;
}
