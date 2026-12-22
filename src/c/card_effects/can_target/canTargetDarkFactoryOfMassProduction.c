#include "global.h"

#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetDarkFactoryOfMassProduction(struct CardEffectArgs *args, u16 target) {
    if (!IS_TOKEN_SLOT(LOCATION_SLOT(target))) {
        if (LOCATION_CARD(target).zone == ((args->player << 7) & 0x80 | 13) &&
            (u32)(card_stats[LOCATION_CARD(target).card] & 32505856) >> 20 <= 20 &&
            (card_stats[LOCATION_CARD(target).card] & 786432) == 0)
            return 1;
    }
    return 0;
}
