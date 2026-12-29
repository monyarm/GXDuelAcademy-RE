#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetFaceUpMonster(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (PLACE_ZONE(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_ORD_5859: {
            u8 controller = LOCATION_PLAYER(LOCATION_CARD(target).zone);

            if (controller != args->player) return 0;
            break;
        }
        case CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET:
            if (target == args->location) return 0;
            break;
    }
    return 1;
}
