#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* used only by cut card 4691 (Acid Trap Hole); names from the Konami card id (YGOPRODeck) */
s32 CanTargetCut4691(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && !LOCATION_CARD(target).face_up &&
        LOCATION_CARD(target).defense_position)
        return 1;
    return 0;
}
