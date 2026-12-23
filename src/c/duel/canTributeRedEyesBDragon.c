#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 CanTributeCard(u32 location, u32 a1, u32 zone);

/* whether a player has a Red-Eyes B. Dragon on the field to Tribute */
u32 CanTributeRedEyesBDragon(u32 player) {
    s32 i;

    for (i = 0; i < 5; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];

        if (location == LOCATION_NONE || LOCATION_SLOT(location) - 100 <= 26u) continue;
        switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
            case CARD_RED_EYES_B_DRAGON:
                if (CanTributeCard(location, 1, 255)) return 1;
        }
    }
    return 0;
}
