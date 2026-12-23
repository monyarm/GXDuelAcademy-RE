#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"

/* 0 while the opponent has a face-up Kycoo the Ghost Destroyer */
u32 CanBanishFromGraveyard(u32 player) {
    s32 i;

    for (i = 0; i <= 4; i++) {
        u32 location = DUEL_FIELD->select.field[OPPONENT(player)][i];

        if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
            LOCATION_U8_CARD(location).face_up &&
            card_number_to_id[LOCATION_U8_CARD(location).card] == CARD_KYCOO_THE_GHOST_DESTROYER)
            return 0;
    }
    return 1;
}
