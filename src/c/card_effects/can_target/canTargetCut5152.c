#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* used only by cut card 5152 (Monster Recovery); names from the Konami card id (YGOPRODeck) */
s32 CanTargetCut5152(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(target) == args->player &&
        LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player &&
        LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER)
        return 1;
    return 0;
}
