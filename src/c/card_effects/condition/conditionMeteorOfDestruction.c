#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionMeteorOfDestruction(struct CardEffectArgs *args) {
    if ((u32)Duelist[OPPONENT(args->player)].life_points > 3000) {
        return 1;
    } else {
        return 0;
    }
}
