#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionInfernoFireBlast(struct CardEffectArgs *args) {
    if (Duelist[args->player].unk_2AF0_4) return 0;
    return 1;
}
