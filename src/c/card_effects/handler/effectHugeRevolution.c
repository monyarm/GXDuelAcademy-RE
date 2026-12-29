#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectHugeRevolution(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        CleanupCardActions();
        for (i = 0; i < Duelist[OPPONENT(args->player)].hand_count; i++)
            SendCardToGraveyard(Duelist[OPPONENT(args->player)].hand[i],
                                CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_GRAVEYARD, args->location);
        for (i = 0; i <= 10; i++) {
            u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
            if (location != LOCATION_NONE)
                SendCardToGraveyard(location,
                                    CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                        CARD_DESTINATION_GRAVEYARD,
                                    args->location);
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
