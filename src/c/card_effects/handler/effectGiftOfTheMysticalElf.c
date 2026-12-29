#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGiftOfTheMysticalElf(struct CardEffectArgs *args)
{
    s32 player, i;
    s32 count = 0;
    if (!args->negated) {
        for (player = 0; player <= 1; player++) {
            for (i = 0; i <= 4; i++) {
                if (DUEL_FIELD->select.field[player][i] != LOCATION_NONE) count++;
            }
        }
        GainLifePoints(args->player, count * 300);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
