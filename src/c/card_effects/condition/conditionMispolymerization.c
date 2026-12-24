#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionMispolymerization(struct CardEffectArgs *args) {
    if (args->event != CARD_EFFECT_EVENT_SPECIAL_SUMMONED ||
        (LOCATION_SLOT(args->event_value) >= 100 && LOCATION_SLOT(args->event_value) <= 126) ||
        IsFusionMonster(LOCATION_CARD(args->event_value).card) == 0)
        return 0;
    return 1;
}
