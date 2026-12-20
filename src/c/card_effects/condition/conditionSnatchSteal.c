// flags: -O1
#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionSnatchSteal(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_IS(args, 6, STANDBY_PHASE)) {
        return 1;
    } else {
        if (NoEmptyFieldSlots(args->player)) {
            return 0;
        } else {
            return 1;
        }
    }
}
