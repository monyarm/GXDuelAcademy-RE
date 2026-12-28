#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 GetToonClass(u16 card);

s32 HasFaceUpToonMonster(u32 player) {
    s32 i;

    for (i = 0; i < 5; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
            GetToonClass(LOCATION_U8_CARD(location).card))
            return 1;
    }
    return 0;
}
