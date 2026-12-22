#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionKarateMan(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.turn_player == args->player) {
        if ((u16)TestCardFlagAt(args->location, 14)) return 1;
    }
    return 0;
}
