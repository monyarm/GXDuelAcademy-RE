#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CostRemoveSpellCounter(struct CardEffectArgs *args) {
    F_08019718(args->location, 1);
    return 1;
}
