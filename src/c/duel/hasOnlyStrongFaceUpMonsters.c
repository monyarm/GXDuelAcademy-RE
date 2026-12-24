#include "global.h"
#include "structs/DuelField.h"
#include "game/duel.h"

/* the player has no Spells or Traps and only face-up monsters with at least 1600 ATK */
s32 HasOnlyStrongFaceUpMonsters(u32 player) {
    s32 found = 0, i;

    for (i = 5; i <= 10; i++)
        if (DUEL_FIELD->select.field[player][i] != LOCATION_NONE) return 0;
    for (i = 0; i <= 4; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE) {
            if (!LOCATION_U8_CARD(location).face_up) goto no;
            if ((u32)LOCATION_U8_CARD(location).atk < 1600) {
            no:
                return 0;
            }
            found = 1;
        }
    }
    return found;
}
