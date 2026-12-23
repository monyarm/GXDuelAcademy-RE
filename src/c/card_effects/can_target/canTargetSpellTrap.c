#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetSpellTrap(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (target == args->location) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            return 1;
        case ZONE_MONSTER:
            switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_CARD(target).card])) {
                case TYPE_TRAP:
                case TYPE_SPELL:
                    return 1;
            }
    }
    return 0;
}
