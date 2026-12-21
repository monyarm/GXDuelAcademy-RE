#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionFrozenSoul(struct CardEffectArgs *args) {
    if ((u32)Duelist[args->player].life_points > (u32)Duelist[OPPONENT(args->player)].life_points - 2000)
        return 0;
    return 1;
}
