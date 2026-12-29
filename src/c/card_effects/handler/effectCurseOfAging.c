#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCurseOfAging(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        for (i = 0; i <= 4; i++) {
            u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
            if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up) {
                QueueLinkCardOrZone(args->player, args->location, location, CARD_LINK_THIS_TURN);
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), location);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
