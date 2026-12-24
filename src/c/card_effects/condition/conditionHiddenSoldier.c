#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionHiddenSoldier(struct CardEffectArgs *args, s32 a1) {
    switch (args->event) {
        case CARD_EFFECT_EVENT_SUMMONED:
        case CARD_EFFECT_EVENT_FLIP_SUMMONED:
            if (args->event_value != LOCATION_NONE &&
                !(LOCATION_SLOT(args->event_value) >= 100 && LOCATION_SLOT(args->event_value) <= 126) &&
                LOCATION_PLAYER(LOCATION_CARD(args->event_value).zone) != args->player &&
                LOCATION_CARD(args->event_value).face_up)
                return (u16)ConditionGraveyardHasMonster(args, a1);
    }
    return 0;
}
