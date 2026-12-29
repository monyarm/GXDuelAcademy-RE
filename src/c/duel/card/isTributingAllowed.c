#include "global.h"
#include "structs/DuelField.h"
#include "game/card.h"
#include "game/duel.h"
#include "card_ids.h"
u16 TestCardFlagAt(u32 location, enum CardFlag flag);

/* not while a face-up Mask of Restrict is on the field */
s32 IsTributingAllowed(void) {
    s32 player, i;

    for (player = 0; player <= 1; player++) {
        for (i = 5; i <= 9; i++) {
            u8 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE &&
                card_number_to_id[LOCATION_U8_CARD(location).card] == CARD_MASK_OF_RESTRICT &&
                LOCATION_U8_CARD(location).face_up && !TestCardFlagAt(location, CARD_FLAG_NEGATED))
                return 0;
        }
    }
    return 1;
}
