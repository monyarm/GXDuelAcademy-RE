#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectSystemDown(struct CardEffectArgs *args)
{
    s32 i;
    s16 location;
    CleanupCardActions();
    for (i = 0; i <= 4; i++) {
        location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
        if (CallCanTarget(args, location))
            SendCardToGraveyard(location, CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_REMOVED,
                                args->location);
    }
    for (i = 0; i < Duelist[OPPONENT(args->player)].graveyard_count; i++) {
        location = Duelist[OPPONENT(args->player)].graveyard[i];
        if (CallCanTarget(args, location))
            SendCardToGraveyard(location, CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_REMOVED,
                                args->location);
    }
    ProcessCardActions();
    return EFFECT_HANDLER_STEP_DONE;
}
