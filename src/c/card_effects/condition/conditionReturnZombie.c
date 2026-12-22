#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionReturnZombie(struct CardEffectArgs *args) {

    if (args->player == DUEL_FIELD->select.turn_player && DUEL_FIELD->select.phase == PHASE_STANDBY &&
        args->event == 2) {

        if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_GRAVEYARD) {
            if (Duelist[args->player].hand_count == 0)
                return (u16)CanPayLifePoints(args->player, args->location, 500);
        }
    }
    return 0;
}
