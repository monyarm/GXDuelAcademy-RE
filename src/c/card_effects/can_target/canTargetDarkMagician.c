#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetDarkMagician(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_KNIGHTS_TITLE &&
        !LOCATION_CARD(target).face_up)
        return 0;
    switch (card_number_to_id[LOCATION_CARD(target).card]) {
        case CARD_DARK_MAGICIAN:
        case CARD_ORD_5165:
            return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
    }
    return 0;
}
