#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectByserShock(struct CardEffectArgs *args)
{
    s32 player, i;
    if (!args->negated) {
        CleanupCardActions();
        for (player = 0; player <= 1; player++) {
            for (i = 0; i <= 10; i++) {
                u8 location = DUEL_FIELD->select.field[player][i];
                if (location != LOCATION_NONE && !LOCATION_U8_CARD(location).face_up)
                    SendCardToGraveyard(location, CARD_DESTINATION_HAND, args->location);
            }
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
