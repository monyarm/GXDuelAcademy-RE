#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by #5935; Decayed Commander; Don Turtle; Marauding Captain; Metal Reflect Slime; Red Gadget - Stronghold

s32 ConditionOnSummon(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (HasEmptyFieldSlots(CARD_EFFECT_ARGS_PLAYER_SHIFT(args))) {
        result = (u16)ConditionCanActivate(args, a1);
    } else {
        result = 0;
    }
    return result;
}
