#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionMispolymerization(struct CardEffectArgs *args) {
    if (args->event != CARD_EFFECT_EVENT_SPECIAL_SUMMONED ||
        (LOCATION_SLOT(args->unk_4) >= 100 && LOCATION_SLOT(args->unk_4) <= 126) ||
        IsFusionMonster(LOCATION_CARD(args->unk_4).card) == 0)
        return 0;
    return 1;
}
