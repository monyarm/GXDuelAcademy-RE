#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectFiendComedian(struct CardEffectArgs *args)
{
    s32 i;
    s32 count;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (Duelist[OPPONENT(args->player)].graveyard_count) {
                    SetTargetSelectRequest(args->player, REQUEST_COIN_CALL, 0, 0);
                    return EFFECT_HANDLER_STEP_127;
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                count = Duelist[OPPONENT(args->player)].graveyard_count;
                CleanupCardActions();
                if (DUEL_FIELD->select.answers[0]) {
                    for (i = 0; i < count; i++)
                        SendCardToGraveyard(Duelist[OPPONENT(args->player)].graveyard[i],
                                            CARD_DESTINATION_REMOVED, args->location);
                } else {
                    for (i = 0; i < count && i < Duelist[args->player].deck_count; i++)
                        SendCardToGraveyard(Duelist[args->player].deck[i], CARD_DESTINATION_GRAVEYARD,
                                            args->location);
                }
                ProcessCardActions();
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
