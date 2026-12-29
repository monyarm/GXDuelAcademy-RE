#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

EffectHandlerStep16 EffectEquip(struct CardEffectArgs *args, u32 target);
EffectHandlerStep16 EffectSparkGun(struct CardEffectArgs *args, u32 target) {
    if (args->origin == ORIGIN_FACE_UP) {
        if (args->target_count == 1) {
            u32 location = args->targets[0];
            if (CallCanTarget(args, location)) {
                ChangeBattlePosition(args->player, location, 0, 0);
                if (LOCATION_CARD(args->location).turn_counter <= 1)
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_INCREMENT_TURN_COUNTER),
                                     args->location);
                else DestroyCard(args->player, args->location, args->location);
            }
        }
        return EFFECT_HANDLER_STEP_DONE;
    }
    return EffectEquip(args, target);
}
