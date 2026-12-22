#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionHandNotEmpty(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        if (Duelist[args->player].hand[i] != args->location) return 1;
    }
    return 0;
}
