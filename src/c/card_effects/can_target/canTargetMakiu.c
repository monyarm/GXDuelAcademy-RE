#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetMakiu(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_CARD(target).zone != PLAYER_ZONE(args->player, ZONE_MONSTER)) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    if (!IS_TOKEN_SLOT(LOCATION_SLOT(target)) &&
        card_number_to_id[LOCATION_CARD(target).card] == CARD_SUMMONED_SKULL)
        return 1;
    if (LOCATION_CARD(target).race == TYPE_THUNDER) return 1;
    return 0;
}
