#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* two other cards in the hand */
s32 ConditionPotOfGenerosity(struct CardEffectArgs *args) {
    s32 i = 0;
    s32 count = 0;

    for (; i < Duelist[args->player].hand_count; i++) {
        if (GetHandCard(args->player, i) != args->location) {
            count++;
            if (count > 1) return 1;
        }
    }
    return 0;
}
