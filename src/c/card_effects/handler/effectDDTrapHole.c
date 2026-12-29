#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDDTrapHole(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (LOCATION_SLOT(LOCATION_CARD(args->event_value).zone) == ZONE_MONSTER) {
                    AskQuestion(str_select_1_of_your_monsters_to_remove);
                    return EFFECT_HANDLER_STEP_127;
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                if (PickFieldLocation(PICK_MONSTER)) {
                    u8 location = DUEL_FIELD->select.picked_location;
                    QueueActionParam(PLAYER_ACTION(args->location, ACTION_REFRESH_SELECTED_CARD), location);
                    CleanupCardActions();
                    SendCardToGraveyard(args->event_value,
                                        CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                            CARD_DESTINATION_REMOVED,
                                        args->location);
                    SendCardToGraveyard(
                        location, CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED,
                        args->location);
                    ProcessCardActions();
                    return EFFECT_HANDLER_STEP_10;
                }
                return EFFECT_HANDLER_STEP_127;
        }
    }
    return 0;
}
