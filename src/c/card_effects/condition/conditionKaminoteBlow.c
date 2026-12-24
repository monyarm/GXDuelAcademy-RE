#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionKaminoteBlow(struct CardEffectArgs *args) {
    s32 i;
    u8 location;
    SWITCH_CARDS_IN_ZONES(i, location, args->player, ZONE_MONSTER, ZONE_MONSTER + 4) {
        case CARD_CHU_SKE_THE_MOUSE_FIGHTER:
        case CARD_MONK_FIGHTER:
        case CARD_MASTER_MONK:
            if (LOCATION_U8_CARD(location).face_up) return 1;
    }
    return 0;
}
