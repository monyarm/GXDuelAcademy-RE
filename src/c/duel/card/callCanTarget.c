#include "global.h"
#include "structs/CardEffect.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"
s32 FindCardEffect(u32 card);

/* asks the can_target function of the effect's card; a card without one can target anything */
u32 CallCanTarget(struct CardEffectArgs *args, u32 target) {
    if (args != NULL) {
        s32 effect = FindCardEffect(LOCATION_CARD(args->location).card);
        u16 (*can_target)(struct CardEffectArgs *args, u16 target);

        if (effect < 0) return 1;
        can_target = (void *)card_effect_table[effect].can_target;
        if (can_target == NULL) return 1;
        return can_target(args, target);
    }
    return 0;
}
