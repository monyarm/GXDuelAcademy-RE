// flags: -O1
#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionSnatchSteal(struct CardEffectArgs *args) {
    if ((args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE)) {
        return 1;
    } else {
        if (NoEmptyFieldSlots(args->player)) {
            return 0;
        } else {
            return 1;
        }
    }
}
