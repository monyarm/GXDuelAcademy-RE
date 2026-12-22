#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionBlackLusterSoldierEnvoyOfTheBeginning(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.turn_player == args->player) {
        if ((u16)TestCardFlagAt(args->location, 14)) {
            if ((u16)TestCardFlagAt(args->location, 19)) {
                if (!(u16)TestCardFlagAt(args->location, 12)) return 1;
            }
        }
    }
    return 0;
}
