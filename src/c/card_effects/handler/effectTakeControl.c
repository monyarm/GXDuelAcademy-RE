#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 RevealCut4764(u16 location); /* sic: it takes the effect first, then the location */
s32 SwitchControl(u16 location, u32);
void QueueActionParams(enum Action action, u32 a, u32 b);
void QueueLinkCardOrZone(u32 player, u32 card, u32 target, u32 kind);
void QueueUseOncePerTurnEffect(u32 location);

/* the player takes control of the target */
enum EffectHandlerStep EffectTakeControl(struct CardEffectArgs *args)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->target_count == 1) {
        u16 location = args->targets[0];
        u16 card = LOCATION_CARD(location).card; /* not read, but it sets the order of the loads */

        if (!RevealCut4764(args->targets[0]) && SwitchControl(args->targets[0], 0)) {
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->targets[0],
                              CARD_FLAG_CONTROL_RETURNS);
            QueueLinkCardOrZone(args->player, args->location, args->targets[0], CARD_LINK_THIS_TURN);
            if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_RESHEF_THE_DARK_BEING)
                QueueUseOncePerTurnEffect(args->location);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
