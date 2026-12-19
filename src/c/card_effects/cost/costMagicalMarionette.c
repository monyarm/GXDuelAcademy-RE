#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CostMagicalMarionette(struct CardEffectArgs *args) {
    F_08019718(args->location, 2);
    return 1;
}
