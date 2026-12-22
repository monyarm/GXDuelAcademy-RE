#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by Breaker the Magical Warrior; Hannibal Necromancer */
s32 ConditionSpellCounter(struct CardEffectArgs *args) {
    if (LOCATION_CARD(args->location).spell_counters != 0) return 1;
    return 0;
}
