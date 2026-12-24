#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionProtectiveSoulAilin(struct CardEffectArgs *args) {
    switch (LOCATION_SLOT(LOCATION_CARD(args->location).zone)) {
        case ZONE_MONSTER:
            return 1;
        case ZONE_SPELL_TRAP:
            if ((u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT) != 0 ||
                CanLinkedCardSpecialSummon(args->player, args->location) != 0)
                return 1;
    }
    return 0;
}
