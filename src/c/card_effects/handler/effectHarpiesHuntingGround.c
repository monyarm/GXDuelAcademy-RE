#include "global.h"
#include "structs/CardEffectArgs.h"

void MoveCardToHand(u32, u32, u32);
s32 EffectHarpiesHuntingGround(struct CardEffectArgs *args, u32 target) {
    u32 result;
    if (args->sub_event == 6) result = EffectDestroyTarget(args, target);
    else result = EffectFieldSpell(args, target);
    return (u16)result;
}
