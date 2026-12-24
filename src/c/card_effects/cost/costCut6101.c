#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 CostCut6101(struct CardEffectArgs *args) {
    if (args->origin == ORIGIN_MONSTER && args->event == 2)
        MoveCardToGraveyard(args->player, args->location, args->location);
    return 1;
}
