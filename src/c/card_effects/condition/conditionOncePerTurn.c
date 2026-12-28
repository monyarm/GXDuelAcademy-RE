#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionOncePerTurn(struct CardEffectArgs *args) {
    s32 result;
    if (DUEL_FIELD->select.turn_player == args->player) {
        result = (u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
    } else {
        result = 0;
    }
    return result;
}
