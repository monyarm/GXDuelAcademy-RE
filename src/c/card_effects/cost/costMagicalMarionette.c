#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CostMagicalMarionette(struct CardEffectArgs *args) {
    RemoveSpellCounters(args->location, 2);
    return 1;
}
