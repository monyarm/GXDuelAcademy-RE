#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionSkullDice(struct CardEffectArgs *args) {
    s32 v0;
    if ((s32)F_08010C10(OPPONENT(args->player), 1, 0) > 0) {
        v0 = 1;
    } else {
        v0 = 0;
    }
    return v0;
}
