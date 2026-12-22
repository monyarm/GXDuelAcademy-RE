#include "global.h"
#include "structs/Duelist.h"
#include "structs/CardEffectArgs.h"

s32 CostMakiu(struct CardEffectArgs *args) {
    Duelist[args->player].unk_2AA6_6 = 1;
    return 1;
}
