#include "global.h"

#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetDesertapir(s32 unused, u16 target) {
    if (target != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(target)) && LOCATION_CARD(target).face_up) {
        if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER &&
            card_number_to_id[LOCATION_CARD(target).card] != CARD_DESERTAPIR)
            return 1;
    }
    return 0;
}
