#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectNoAttacksForTurns(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_RESET_TURN_COUNTER), args->location);
        if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_SWORDS_OF_REVEALING_LIGHT) {
            for (i = 0; i <= 4; i++) {
                u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
                if (location != LOCATION_NONE && !LOCATION_CARD(location).face_up)
                    FlipFieldCard(args->player, location, 1);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
