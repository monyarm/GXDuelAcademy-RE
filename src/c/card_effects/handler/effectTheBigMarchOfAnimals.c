#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectTheBigMarchOfAnimals(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        for (i = 0; i <= 4; i++) {
            u32 location = TargetSelect.field[args->player][i];
            if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                QueueLinkCardOrZone(args->player, args->location, location, CARD_LINK_THIS_TURN);
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), location);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
