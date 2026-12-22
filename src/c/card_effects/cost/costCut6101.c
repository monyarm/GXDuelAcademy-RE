#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 CostCut6101(struct CardEffectArgs *args) {
    if (args->sub_event == 3 && args->event == 2) F_08018518(args->player, args->location, args->location);
    return 1;
}
