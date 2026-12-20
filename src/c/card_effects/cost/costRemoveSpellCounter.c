#include "global.h"
#include "structs/CardEffectArgs.h"

s32 CostRemoveSpellCounter(struct CardEffectArgs *args) {
    RemoveSpellCounters(args->location, 1);
    return 1;
}
