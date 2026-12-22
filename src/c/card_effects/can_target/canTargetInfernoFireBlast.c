#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetInfernoFireBlast(struct CardEffectArgs *args, u16 target) {
    if (!(LOCATION_CARD(target).zone == PLAYER_ZONE(args->player, ZONE_MONSTER))) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    if (card_number_to_id[LOCATION_CARD(target).card] != CARD_RED_EYES_B_DRAGON) return 0;
    if ((u16)TestCardFlagAt(target, CARD_FLAG_CANNOT_ATTACK) != 0) return 0;
    return 1;
}
