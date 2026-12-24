#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionInfernoFireBlast(struct CardEffectArgs *args) {
    if (Duelist[args->player].red_eyes_attacked) return 0;
    return 1;
}
