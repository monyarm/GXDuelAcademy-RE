#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* used only by cut card 5331 (Ready for Intercepting); names from the Konami card id (YGOPRODeck) */
s32 CanTargetCut5331(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    switch (LOCATION_CARD(target).race) {
        case TYPE_WARRIOR:
        case TYPE_SPELLCASTER:
            return 1;
    }
    return 0;
}
