#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionFinalDestiny(struct CardEffectArgs *args) {
    s32 count = 0;
    s32 i;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        u32 location = Duelist[args->player].hand[i];
        if (location != args->location) count++;
    }
    if (count <= 4) return 0;
    return 1;
}
