#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionDesCroaking(struct CardEffectArgs *args) {
    u8 location;
    s32 i = 0;
    s32 count = 0;
    SWITCH_CARDS_IN_ZONES(i, location, args->player, ZONE_MONSTER, ZONE_MONSTER + 4) {
        case CARD_DES_FROG:
            if (LOCATION_U8_CARD(location).face_up) {
                count++;
                if (count > 2) return 1;
            }
    }
    return 0;
}
