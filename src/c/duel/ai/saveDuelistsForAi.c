#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/random.h"
#include "structs/AiWork.h"
#include "structs/DuelField.h"

/* what the AI tries out happens on the real Duelists: keeps a copy; the player's face-down monsters get a DEF the
   AI guesses, up to 1.19 times theirs */
void SaveDuelistsForAi(void) {
    s32 i;

    LoadDataInWordChuncks(&AiSavedDuelists, &Duelist, sizeof(AiSavedDuelists));
    for (i = 0; i <= 4; i++) {
        u8 location = DUEL_FIELD->select.field[0][i];

        if (location != LOCATION_NONE && LOCATION_U8_CARD(location).defense_position &&
            !LOCATION_U8_CARD(location).face_up) {
            s32 def = LOCATION_U8_CARD(location).def;

            def *= Random() % 120;
            LOCATION_U8_CARD(location).def = def / 100;
        }
    }
}
