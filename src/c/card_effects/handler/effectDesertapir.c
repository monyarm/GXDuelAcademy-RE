#include "global.h"

#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 EffectDesertapir(struct CardEffectArgs *args) {
    if (!args->negated) {
        if (CountCardInZones(CARD_LIGHT_OF_INTERVENTION, 255, 3, 32, 270, 1) == 0 &&
            CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
            if (CallCanTarget(args, args->target) != 0) {
                if (LOCATION_CARD(args->target).defense_position) {
                    F_0801A2BC(args->player, args->target, 0);
                } else {
                    ChangeBattlePosition(args->player, args->target, 1, 0);
                }
            }
        }
    }
    return 0;
}
