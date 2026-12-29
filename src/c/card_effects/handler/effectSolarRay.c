#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/TargetSelect.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSolarRay(struct CardEffectArgs *args)
{
    s32 slot;
    s32 count;
    u8 location;
    if (!args->negated) {
        count = 0;
        slot = 0;
        do {
            location = TargetSelect.field[args->player][slot];
            if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                count += 1;
            }
            slot += 1;
        } while (slot <= 4);
        if (count > 0) {
            InflictDamage(OPPONENT(args->player), count * 600);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
