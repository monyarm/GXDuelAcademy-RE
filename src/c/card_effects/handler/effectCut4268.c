#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

/* used only by cut card 4268 (The Little Swordsman of Aile); names from the Konami card id (YGOPRODeck) */
enum EffectHandlerStep EffectCut4268(struct CardEffectArgs *args)
{
    QueueLinkCardOrZone(args->player, LOCATION_CARD(args->location).card, args->location,
                        CARD_LINK_THIS_TURN);
    return EFFECT_HANDLER_STEP_DONE;
}
