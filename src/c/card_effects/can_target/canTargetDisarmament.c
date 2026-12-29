#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetDisarmament(struct CardEffectArgs *args, u16 target) {
    if (!LOCATION_CARD(target).face_up) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_SPELL_TRAP) return 0;
    switch (LOCATION_CARD(target).link_kind) {
        case CARD_LINK_EQUIP:
        case CARD_LINK_UNION:
        case CARD_LINK_ABSORBED:
            return 1;
    }
    return 0;
}
