#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);

/* the Field Spell takes effect: the other Field Spells in play are destroyed, a face-down one only on the
   player's own side */
enum EffectHandlerStep EffectFieldSpell(struct CardEffectArgs *args)
{
    s32 player;

    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_FIELD &&
        LOCATION_CARD(args->location).face_up) {
        CleanupCardActions();
        for (player = 0; player <= 1; player++) {
            u32 location = DUEL_FIELD->select.field[player][10];

            if (location != LOCATION_NONE && location != args->location) {
                if (LOCATION_CARD(location).face_up ||
                    LOCATION_PLAYER(LOCATION_CARD(location).zone) ==
                        LOCATION_PLAYER(LOCATION_CARD(args->location).zone))
                    SendCardToGraveyard(location,
                                        CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                            CARD_DESTINATION_GRAVEYARD,
                                        args->location);
            }
        }
        ProcessCardActions();
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_CHANGE_FIELD), args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
