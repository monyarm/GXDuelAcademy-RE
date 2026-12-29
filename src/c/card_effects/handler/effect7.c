#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep Effect7(struct CardEffectArgs *args)
{
    s32 i;
    s32 count = 0;
    if (!args->negated) {
        for (i = 5; i <= 9; i++) {
            u32 location = DUEL_FIELD->select.field[args->player][i];
            if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                card_number_to_id[LOCATION_CARD(location).card] == CARD_7 && LOCATION_CARD(location).face_up)
                count++;
        }
        if (count > 2) {
            DrawCards(args->player, 3);
            CleanupCardActions();
            for (i = 5; i <= 9; i++) {
                u32 location = DUEL_FIELD->select.field[args->player][i];
                if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                    card_number_to_id[LOCATION_CARD(location).card] == CARD_7 &&
                    LOCATION_CARD(location).face_up)
                    SendCardToGraveyard(location,
                                        CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                            CARD_DESTINATION_GRAVEYARD,
                                        args->location);
            }
            ProcessCardActions();
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
