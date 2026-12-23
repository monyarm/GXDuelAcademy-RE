#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"

s32 EffectInjectionFairyLily(struct CardEffectArgs *args) {
    if (!args->negated)
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                          CARD_FLAG_ONCE_PER_TURN_EFFECT);
    return 0;
}
