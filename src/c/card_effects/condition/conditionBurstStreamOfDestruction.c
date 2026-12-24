#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionBurstStreamOfDestruction(struct CardEffectArgs *args) {
    if (Duelist[args->player].blue_eyes_attacked) return 0;
    return 1;
}
