#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionBlackLusterSoldierEnvoyOfTheBeginning(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.turn_player == args->player) {
        if ((u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) {
            if ((u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2)) {
                if (!(u16)TestCardFlagAt(args->location, CARD_FLAG_CANNOT_ATTACK)) return 1;
            }
        }
    }
    return 0;
}
