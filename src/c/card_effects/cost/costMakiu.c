#include "global.h"
#include "structs/Duelist.h"
#include "structs/CardEffectArgs.h"

s32 CostMakiu(struct CardEffectArgs *args) {
    Duelist[args->player].battle_phase_used = 1;
    return 1;
}
