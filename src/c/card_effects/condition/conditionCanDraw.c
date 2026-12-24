#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionCanDraw(struct CardEffectArgs *args) {
    s32 i;
    u8 location;
    SWITCH_CARDS_IN_ZONES_IF(i, location, OPPONENT(args->player), ZONE_MONSTER, ZONE_MONSTER + 4,
                             LOCATION_U8_CARD(location).face_up) {
        case CARD_PROTECTOR_OF_THE_SANCTUARY:
            return 0;
    }
    return 1;
}
