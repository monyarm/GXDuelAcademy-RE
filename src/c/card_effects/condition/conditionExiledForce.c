#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
s32 ConditionExiledForce(struct CardEffectArgs *args) {
    if (!CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location)) return 0;
    return 1;
}
