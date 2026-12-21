#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionPainfulChoice(struct CardEffectArgs *args) {
    s32 result = 0;
    if ((u32)Duelist[args->player].deck_count > 4) result = 1;
    return result;
}
