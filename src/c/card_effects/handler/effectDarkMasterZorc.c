#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
EffectHandlerStep16 EffectDarkMasterZorc(struct CardEffectArgs *args, u32 target) {
    s32 i;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START: {
            u32 die;
            s32 shown;
            QueueUseOncePerTurnEffect(args->location);
            die = Random() % 6;
            shown = die + 1;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_ROLL_DIE), shown);
            switch (die) {
                case 0:
                case 1:
                    return EFFECT_HANDLER_STEP_120;
                case 2:
                case 3:
                case 4:
                    return 110;
                case 5:
                    return EFFECT_HANDLER_STEP_100;
            }
            break;
        }
        case EFFECT_HANDLER_STEP_120:
            return (EffectHandlerStep16)EffectRaigeki(args, target);
        case 110:
            AskQuestion(str_select_opponents_monster_to_destroy);
            return 111;
        case 111:
            if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                u8 location = DUEL_FIELD->select.picked_location;
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), location,
                                  ACTION_REFRESH_SELECTED_CARD);
                DestroyCard(args->player, location, args->location);
                return EFFECT_HANDLER_STEP_10;
            }
            return 111;
        case EFFECT_HANDLER_STEP_100:
            CleanupCardActions();
            for (i = 0; i <= 4; i++) {
                u32 location = TargetSelect.field[args->player][i];
                if (location != LOCATION_NONE)
                    SendCardToGraveyard(location,
                                        CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                            CARD_DESTINATION_GRAVEYARD,
                                        args->location);
            }
            ProcessCardActions();
            return EFFECT_HANDLER_STEP_10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
