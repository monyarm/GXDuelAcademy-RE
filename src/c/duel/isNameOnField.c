#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 IsSameNameCard(u32 card, u32 other);

/* whether another monster on the field has the name of the card at a location */
s32 IsNameOnField(s32 location) {
    s32 player, i;

    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            s32 other = DUEL_FIELD->select.field[player][i];

            if (other == location) continue;
            if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) {
                if (!IS_TOKEN_SLOT_U32(LOCATION_SLOT(other))) continue;
                if (LOCATION_CARD(location).card == LOCATION_CARD(other).card) return 1;
            } else {
                if (!LOCATION_CARD(other).face_up) continue;
                if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(other))) continue;
                if (IsSameNameCard(LOCATION_CARD(location).card, LOCATION_CARD(other).card)) return 1;
            }
        }
    }
    return 0;
}
