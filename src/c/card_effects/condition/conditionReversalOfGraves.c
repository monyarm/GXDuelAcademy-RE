#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 ConditionReversalOfGraves(struct CardEffectArgs *args) {

    s32 result;

    if (Duelist[args->player].graveyard_count > 14u) {
        result = (u16)CanPayLifePoints(args->player, args->location, 1000);
    } else {
        result = 0;
    }
    return result;
}
