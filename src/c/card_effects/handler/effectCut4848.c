#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

/* used only by cut card 4848 (The Inexperienced Spy); names from the Konami card id (YGOPRODeck) */
enum EffectHandlerStep EffectCut4848(struct CardEffectArgs *args)
{
    if (!args->negated && Duelist[OPPONENT(args->player)].hand_count != 0 &&
        PickFieldLocation(PICK_OPPONENT(PICK_HAND)) == 0)
        return 128;
    return EFFECT_HANDLER_STEP_DONE;
}
