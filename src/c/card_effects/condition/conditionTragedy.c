#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionTragedy(struct CardEffectArgs *args) {
    if (args->event == CARD_EFFECT_EVENT_POSITION_CHANGED &&
        LOCATION_PLAYER(LOCATION_CARD(args->event_value).zone) != args->player &&
        LOCATION_CARD(args->event_value).defense_position && LOCATION_CARD(args->event_value).face_up)
        return 1;
    return 0;
}
