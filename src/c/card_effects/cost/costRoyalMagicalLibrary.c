#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CostRoyalMagicalLibrary(struct CardEffectArgs *args) {
    RemoveSpellCounters(args->location, 3);
    return 1;
}
