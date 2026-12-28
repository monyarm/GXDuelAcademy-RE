#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetTrickysMagic4(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_CARD(target).zone != PLAYER_ZONE(args->player, ZONE_MONSTER)) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    if (card_number_to_id[LOCATION_CARD(target).card] == CARD_TRICKY) return 1;
    return 0;
}

s32 CanTargetTheCreatorInHand(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_CARD(target).zone != PLAYER_ZONE(args->player, ZONE_HAND)) return 0;
    if (card_number_to_id[LOCATION_CARD(target).card] != CARD_THE_CREATOR) return 0;
    return 1;
}
