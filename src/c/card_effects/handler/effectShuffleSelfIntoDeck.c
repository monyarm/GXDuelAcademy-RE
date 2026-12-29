#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectShuffleSelfIntoDeck(struct CardEffectArgs *args)
{
    u8 unused[0x200];
    if (args->origin == ORIGIN_GRAVEYARD) {
        ReturnCardToDeck(args->player, args->location, 1, LOCATION_CARD(args->location).card);
        QueueAction(PLAYER_ACTION(args->location & LOCATION_PLAYER_BIT, ACTION_SHUFFLE_DECK));
    }
    return EFFECT_HANDLER_STEP_DONE;
}
