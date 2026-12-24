#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetOpponentMonster(struct CardEffectArgs *args, u16 target) {
    if ((args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE)) return 1;
    if (args->player == LOCATION_PLAYER(LOCATION_CARD(target).zone)) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_CHANGE_OF_HEART:
        case CARD_RESHEF_THE_DARK_BEING:
            if (card_number_to_id[LOCATION_CARD(target).card] == CARD_MATAZA_THE_ZAPPER &&
                LOCATION_CARD(target).face_up)
                return 0;
    }
    return 1;
}
