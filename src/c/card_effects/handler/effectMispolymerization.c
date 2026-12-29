#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectMispolymerization(struct CardEffectArgs *args)
{
    s32 player, i;
    if (!args->negated) {
        CleanupCardActions();
        for (player = 0; player <= 1; player++) {
            for (i = 0; i <= 4; i++) {
                u32 location = DUEL_FIELD->select.field[player][i];
                if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                    IsFusionMonster(LOCATION_CARD(location).card) && LOCATION_CARD(location).face_up)
                    SendCardToGraveyard(location, CARD_MOVE_BY(args->player) | CARD_DESTINATION_DECK_TOP,
                                        args->location);
            }
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
