#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectCopycat(struct CardEffectArgs *args, u32 target)
{
    s32 found = 0;
    if (args->target_count == 1 && LOCATION_CARD(args->location).face_up &&
        LOCATION_CARD(args->location).zone == PLAYER_ZONE(args->player & 1, ZONE_MONSTER)) {
        u8 location = args->targets[0];
        if (CanTargetOpponentFaceUp(args, location)) {
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_EFFECT_VALUE_BYTES), args->location,
                              location);
            found = 1;
        }
    }
    if (!found)
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_EFFECT_VALUE_BYTES), args->location, 255);
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
    return EFFECT_HANDLER_STEP_DONE;
}
