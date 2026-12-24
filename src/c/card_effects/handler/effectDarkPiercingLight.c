#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 EffectDarkPiercingLight(struct CardEffectArgs *args) {
    s32 i;
    if (!args->negated) {
        for (i = 0; i <= 4; i++) {
            u8 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
            if (location != LOCATION_NONE && !LOCATION_U8_CARD(location).face_up)
                FlipFieldCard(args->player, location, 1);
        }
    }
    return 0;
}
