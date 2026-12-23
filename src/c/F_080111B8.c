#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);

/* the location of the face-up Field Spell with flag 32 but not 31, or 255 */
u32 F_080111B8(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        u8 location = DUEL_FIELD->select.field[i][10];

        if (location != 255 && LOCATION_U8_CARD(location).face_up &&
            !TestCardFlagAt(location, CARD_FLAG_UNK_31) && TestCardFlagAt(location, CARD_FLAG_UNK_32))
            return location;
    }
    return 255;
}
