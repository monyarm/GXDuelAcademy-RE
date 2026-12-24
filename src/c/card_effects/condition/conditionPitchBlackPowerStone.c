#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionPitchBlackPowerStone(struct CardEffectArgs *args) {
    if ((u16)TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED) == 0) return 1;
    if (LOCATION_CARD(args->location).spell_counters != 0)
        return (u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
    return 0;
}
