#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

/* 2 other cards are in the hand */
s32 ConditionCut4902(struct CardEffectArgs *args) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < Duelist[args->player].hand_count; i++) {
        u32 location = Duelist[args->player].hand[i];

        if (location != args->location) {
            count++;
            if (count > 1) return 1;
        }
    }
    return 0;
}
