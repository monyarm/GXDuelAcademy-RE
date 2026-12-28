#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionRedEyesBChick(struct CardEffectArgs *args, u32 target) {
    s32 i;
    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_MONSTER) return 0;
    if (!LOCATION_CARD(args->location).face_up) return 0;
    if (!ConditionCanActivate(args, target)) return 0;
    if (!ConditionSendToGraveyard(args, target)) return 0;
    SWITCH_CARDS_IN_PILE(i, args->player, hand) {
        case CARD_RED_EYES_B_DRAGON:
            return 1;
    }
    return 0;
}
