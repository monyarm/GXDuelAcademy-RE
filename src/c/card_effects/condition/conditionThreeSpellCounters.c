#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionThreeSpellCounters(struct CardEffectArgs *args, s32 target) {
    if (LOCATION_CARD(args->location).spell_counters == 3 &&
        (u16)CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location) != 0)
        return (u16)ConditionDeckHasMatch(args, target);
    return 0;
}
