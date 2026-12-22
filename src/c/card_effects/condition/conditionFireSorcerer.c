#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionFireSorcerer(struct CardEffectArgs *args) {
    if (Duelist[args->player].hand_count <= 1u) return 0;
    return 1;
}
