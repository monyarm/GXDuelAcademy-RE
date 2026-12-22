#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionMagicalMarionette(struct CardEffectArgs *args) {
    if (LOCATION_CARD(args->location).spell_counters >= 2) return 1;
    return 0;
}
