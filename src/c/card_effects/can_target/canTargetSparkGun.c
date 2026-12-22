#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetSparkGun(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if ((LOCATION_SLOT(target) >= 100 && LOCATION_SLOT(target) <= 126)) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    if (!((CARD_EFFECT_ARGS_SUB_EVENT_IS(args, 6) ||
           (LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player &&
            card_number_to_id[LOCATION_CARD(target).card] == CARD_ELEMENTAL_HERO_SPARKMAN))))
        return 0;
    return 1;
}
