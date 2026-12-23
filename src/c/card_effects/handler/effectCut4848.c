#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* used only by cut card 4848 (The Inexperienced Spy); names from the Konami card id (YGOPRODeck) */
s32 EffectCut4848(struct CardEffectArgs *args) {
    if (!args->negated && Duelist[OPPONENT(args->player)].hand_count != 0 &&
        PickFieldLocation(PICK_OPPONENT(PICK_HAND)) == 0)
        return 128;
    return 0;
}
