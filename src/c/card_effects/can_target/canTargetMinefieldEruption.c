#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetMinefieldEruption(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if ((LOCATION_SLOT(target) >= 100 && LOCATION_SLOT(target) <= 126) ||
        LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player ||
        card_number_to_id[LOCATION_CARD(target).card] != CARD_MINE_GOLEM)
        return 0;
    return LOCATION_CARD(target).face_up;
}
