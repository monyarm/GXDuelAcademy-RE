#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionGearGolemTheMovingFortress(struct CardEffectArgs *args) {
    if (CanPayLifePoints(args->player, args->location, 800) != 0 && DUEL_FIELD->select.unk_1E_2 <= 2) {
        if (!(u16)TestCardFlagAt(args->location, 14)) return 1;
    }
    return 0;
}
