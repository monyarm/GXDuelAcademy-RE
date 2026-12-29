#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 IsOncePerTurnEffectMonster(s32 location);
void QueueActionParams(enum Action action, u32 a, u32 b);

s32 QueueUseOncePerTurnEffect(s32 location) {
    if (IsOncePerTurnEffectMonster(location)) {
        QueueActionParams(
            PLAYER_ACTION(LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT, ACTION_CLEAR_CARD_FLAG),
            (u16)location, CARD_FLAG_ONCE_PER_TURN_EFFECT);
        return 1;
    }
    return 0;
}
