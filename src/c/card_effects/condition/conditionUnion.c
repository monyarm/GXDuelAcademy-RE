#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionUnion(struct CardEffectArgs *args) {
    switch (LOCATION_SLOT(LOCATION_CARD(args->location).zone)) {
        case ZONE_MONSTER:
            return 1;
        case ZONE_SPELL_TRAP:
            return (u16)CanLinkedCardSpecialSummon(args->player, args->location);
    }
    return 0;
}
