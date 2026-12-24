#include "global.h"
#include "structs/DuelField.h"
#include "game/duel.h"

/* lists the cards on the field with this link target; returns how many */
s32 F_080113E4(u32 target, u8 *out) {
    s32 count = 0, player, i;

    for (player = 0; player <= 1; player++) {
        for (i = 0; i <= 10; i++) {
            u8 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) &&
                LOCATION_U8_CARD(location).link_target == target)
                out[count++] = location;
        }
    }
    return count;
}
