#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionExiledForce(struct CardEffectArgs *args) {
    if (CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location) << 16 == 0) return 0;
    return 1;
}
