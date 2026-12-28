#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionRitual(struct CardEffectArgs *args, u32 target) {
    u8 candidates[16];
    if (!ConditionCanActivate(args, target)) {
        return 0;
    } else {
        if (IsTributingAllowed() == 0) {
            return 0;
        } else {
            if ((s32)ListRitualCandidates(args->player, args->location, candidates) > 0) {
                return 1;
            } else {
                return 0;
            }
        }
    }
}
