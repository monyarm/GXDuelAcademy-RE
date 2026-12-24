#include "global.h"
#include "structs/CardEffectArgs.h"

void MoveCardToHand(u32, u32, u32);
s32 EffectHarpiesHuntingGround(struct CardEffectArgs *args, u32 target) {
    u32 result;
    if (args->origin == ORIGIN_FACE_UP) result = EffectDestroyTarget(args, target);
    else result = EffectFieldSpell(args, target);
    return (u16)result;
}
