#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 IsOncePerTurnEffectMonster(s32 location);
void QueueActionParams(u32 action, u32 a, u32 b);

s32 QueueUseOncePerTurnEffect(s32 location) {
    if (IsOncePerTurnEffectMonster(location)) {
        QueueActionParams(LOCATION_CARD(location).zone & 128 ? PLAYER_ACTION(1, 60) : 60, (u16)location, 14);
        return 1;
    }
    return 0;
}
