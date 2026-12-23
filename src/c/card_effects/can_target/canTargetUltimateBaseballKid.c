#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetUltimateBaseballKid(struct CardEffectArgs *args, u16 target) {
    if (target == args->location) return 0;
    if (target == LOCATION_NONE) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    if (card_number_to_id[LOCATION_CARD(target).card] == CARD_DARK_MAGICIAN_OF_CHAOS) return 0;
    return (u16)CardHasAttribute(target, ATTR_FIRE);
}
