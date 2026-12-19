#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CostRoyalMagicalLibrary(struct CardEffectArgs *args) {
    F_08019718(args->location, 3);
    return 1;
}
