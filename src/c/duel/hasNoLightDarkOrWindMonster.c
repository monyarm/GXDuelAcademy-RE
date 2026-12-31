#include "global.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
u16 CardHasAttribute(u32 location, enum Attribute attribute);

s32 HasNoLightDarkOrWindMonster(u32 player) {
    s32 i;

    for (i = 0; i <= 4; i++) {
        u32 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
            (CardHasAttribute(location, ATTR_LIGHT) || CardHasAttribute(location, ATTR_DARK) ||
             CardHasAttribute(location, ATTR_WIND)))
            return 0;
    }
    return 1;
}
