#include "global.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
u16 CardHasAttribute(u32 location, u32 attribute);

/* 1 unless the player has a face-up LIGHT, DARK or WIND monster */
s32 F_0801F770(u32 player) {
    s32 i;

    for (i = 0; i <= 4; i++) {
        u32 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
            (CardHasAttribute(location, 1) || CardHasAttribute(location, 2) || CardHasAttribute(location, 6)))
            return 0;
    }
    return 1;
}
