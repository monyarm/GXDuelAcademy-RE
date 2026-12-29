#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSecretBarrel(struct CardEffectArgs *args)
{
    s32 i;
    s32 count = 0;
    if (!args->negated) {
        for (i = 0; i <= 10; i++) {
            if (DUEL_FIELD->select.field[OPPONENT(args->player)][i] != LOCATION_NONE) count++;
        }
        count += Duelist[OPPONENT(args->player)].hand_count;
        InflictDamage(OPPONENT(args->player), count * 200);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
