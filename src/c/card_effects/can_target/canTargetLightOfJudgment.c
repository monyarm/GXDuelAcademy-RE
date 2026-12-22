#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetLightOfJudgment(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) == OPPONENT(args->player)) {
        switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
            case ZONE_HAND:
                return 1;
        }
    }
    return 0;
}
