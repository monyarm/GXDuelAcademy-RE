#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSandGambler(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                QueueUseOncePerTurnEffect(args->location);
                SetTargetSelectRequest(args->player, REQUEST_THREE_COINS, 0, 0);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                switch (DUEL_FIELD->select.answers[0]) {
                    case 7:
                        CleanupCardActions();
                        for (i = 0; i <= 4; i++) {
                            u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
                            if (location != LOCATION_NONE)
                                SendCardToGraveyard(location,
                                                    CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                                        CARD_DESTINATION_GRAVEYARD,
                                                    args->location);
                        }
                        ProcessCardActions();
                        break;
                    case 0:
                        CleanupCardActions();
                        for (i = 0; i <= 4; i++) {
                            u32 location = DUEL_FIELD->select.field[args->player][i];
                            if (location != LOCATION_NONE)
                                SendCardToGraveyard(location,
                                                    CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                                        CARD_DESTINATION_GRAVEYARD,
                                                    args->location);
                        }
                        ProcessCardActions();
                        break;
                }
        }
    }
    return 0;
}
