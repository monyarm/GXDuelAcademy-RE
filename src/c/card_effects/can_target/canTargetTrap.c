#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* a monster has to be face up, a Spell or Trap that is not may be any */
u16 CanTargetTrap(struct CardEffectArgs *args, u16 target) {
    REFUSE_TOKEN(target);
    switch (PLACE_ZONE(LOCATION_CARD(target).zone)) {
        case ZONE_SPELL_TRAP:
            if (!LOCATION_CARD(target).face_up) return 1;
            return CanTargetTrapCard(args, target);
        case ZONE_MONSTER:
            if (LOCATION_CARD(target).face_up) return CanTargetTrapCard(args, target);
            break;
    }
    return 0;
}
