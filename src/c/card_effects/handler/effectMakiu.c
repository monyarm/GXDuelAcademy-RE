#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectMakiu(struct CardEffectArgs *args)
{
    s32 i;
    u32 atk;
    if (!args->negated && args->target_count == 1 && CanTargetMakiu(args, args->targets[0])) {
        atk = LOCATION_CARD(args->targets[0]).atk;
        CleanupCardActions();
        for (i = 0; i <= 4; i++) {
            u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
            if (location != LOCATION_NONE && LOCATION_CARD(location).face_up &&
                LOCATION_CARD(location).def <= atk)
                SendCardToGraveyard(location,
                                    CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                        CARD_DESTINATION_GRAVEYARD,
                                    args->location);
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
