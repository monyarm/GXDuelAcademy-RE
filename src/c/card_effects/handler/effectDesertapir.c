#include "global.h"

#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDesertapir(struct CardEffectArgs *args)
{
    if (!args->negated) {
        if (CountCardInZones(CARD_LIGHT_OF_INTERVENTION, LOCATION_NONE, PLAYER_MASK_BOTH,
                             ZONE_MASK_SPELL_TRAP, STATE_ACTIVE, 1) == 0 &&
            args->target_count == 1) {
            if (CallCanTarget(args, args->targets[0]) != 0) {
                if (LOCATION_CARD(args->targets[0]).defense_position) {
                    FlipFieldCard(args->player, args->targets[0], 0);
                } else {
                    ChangeBattlePosition(args->player, args->targets[0], 1, 0);
                }
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
