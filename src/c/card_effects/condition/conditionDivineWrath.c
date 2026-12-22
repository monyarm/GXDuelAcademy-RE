#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionDivineWrath(struct CardEffectArgs *args, struct CardEffectArgs *other) {
    if (other != 0) {
        switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_CARD(other->location).card])) {
            case TYPE_TRAP:
            case TYPE_SPELL:
                break;
            default:
                if (ConditionHandNotEmpty(args, other)) return 1;
        }
    }
    return 0;
}
