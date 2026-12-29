#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectHarpieLady3(struct CardEffectArgs *args)
{
    if (args->event_value != args->location) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), (u8)args->event_value);
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_ATTACK_LOCK_TURNS), (u8)args->event_value,
                          5);
    }
    if (args->event_value_2 != args->location) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), (u8)args->event_value_2);
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_ATTACK_LOCK_TURNS), (u8)args->event_value_2,
                          5);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
