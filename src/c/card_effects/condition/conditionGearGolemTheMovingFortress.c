#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionGearGolemTheMovingFortress(struct CardEffectArgs *args) {
    if (CanPayLifePoints(args->player, args->location, 800) != 0 && DUEL_FIELD->select.phase <= 2) {
        if (!(u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) return 1;
    }
    return 0;
}
