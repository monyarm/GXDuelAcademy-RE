#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionRoyalMagicalLibrary(struct CardEffectArgs *args) {
    if (ConditionCanDraw(args) == 0 || LOCATION_CARD(args->location).spell_counters < 3) return 0;
    return 1;
}
