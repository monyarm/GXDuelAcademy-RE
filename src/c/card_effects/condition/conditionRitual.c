#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionRitual(struct CardEffectArgs *args, u32 a1) {
    u8 sp0[16];
    if (!ConditionCanActivate(args, a1)) {
        return 0;
    } else {
        if (IsTributingAllowed() == 0) {
            return 0;
        } else {
            if ((s32)F_0805A5EC(args->player, args->location, sp0) > 0) {
                return 1;
            } else {
                return 0;
            }
        }
    }
}
