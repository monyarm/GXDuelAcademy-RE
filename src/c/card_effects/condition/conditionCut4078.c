#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionCut4078(struct CardEffectArgs *args) {
    if (Duelist[args->player].normal_summon_used) return 0;
    return 1;
}
