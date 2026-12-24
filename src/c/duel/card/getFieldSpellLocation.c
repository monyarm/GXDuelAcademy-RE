#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);

/* the location of the Field Spell in effect, or LOCATION_NONE */
u32 GetFieldSpellLocation(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        u8 location = DUEL_FIELD->select.field[i][10];

        if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
            !TestCardFlagAt(location, CARD_FLAG_NEGATED) && TestCardFlagAt(location, CARD_FLAG_ACTIVATED))
            return location;
    }
    return LOCATION_NONE;
}
