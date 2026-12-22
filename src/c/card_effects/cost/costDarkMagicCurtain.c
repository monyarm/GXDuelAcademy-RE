#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 CostDarkMagicCurtain(struct CardEffectArgs *args) {
    F_0801ABD0(args->player, F_080E2304(Duelist[args->player].life_points));
    return 1;
}
