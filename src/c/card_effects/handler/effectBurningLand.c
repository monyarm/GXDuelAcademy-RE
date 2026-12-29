#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectBurningLand(struct CardEffectArgs *args)
{
    s32 player;
    if (!args->negated) {
        if (DUEL_FIELD->select.phase == PHASE_STANDBY) {
            InflictDamage(DUEL_FIELD->select.turn_player, 500);
        } else {
            CleanupCardActions();
            for (player = 0; player <= 1; player++) {
                u32 location = DUEL_FIELD->select.field[player][10];
                if (location != LOCATION_NONE)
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
