#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionLadyAssailantOfFlames(struct CardEffectArgs *args) {
    if (Duelist[args->player].deck_count <= 2U) {
        return 0;
    } else {
        return 1;
    }
}
