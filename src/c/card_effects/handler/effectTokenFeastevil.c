#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectTokenFeastevil(struct CardEffectArgs *args)
{
    s32 player, i;
    s32 count = 0;
    if (!args->negated) {
        CleanupCardActions();
        for (player = 0; player <= 1; player++) {
            for (i = 0; i <= 9; i++) {
                u32 location = DUEL_FIELD->select.field[player][i];
                if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
                    SendCardToGraveyard(location,
                                        CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                            CARD_DESTINATION_GRAVEYARD,
                                        args->location);
                    count++;
                }
            }
        }
        ProcessCardActions();
        InflictDamage(OPPONENT(args->player), count * 300);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
