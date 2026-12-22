#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 EffectStandbyCounter(struct CardEffectArgs *args) {

    s32 action;
    if (args->sub_event == 3 && args->event == 2) {

        if (LOCATION_PLAYER(LOCATION_CARD(args->location).zone) == DUEL_FIELD->select.turn_player &&
            LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER) {
            if (args->location != 0) {
                action = ACTION_PLAYER_1 | ACTION_INCREMENT_TURN_COUNTER;
            } else {
                action = ACTION_INCREMENT_TURN_COUNTER;
            }
            QueueActionParam(action, args->location);
        }
    }
    return 0;
}
