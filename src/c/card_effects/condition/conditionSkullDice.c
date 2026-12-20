#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionSkullDice(struct CardEffectArgs *args) {
    s32 result;
    if ((s32)F_08010C10(OPPONENT(args->player), 1, 0) > 0) {
        result = 1;
    } else {
        result = 0;
    }
    return result;
}
