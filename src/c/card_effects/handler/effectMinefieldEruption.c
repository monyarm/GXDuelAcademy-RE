#include "global.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

u16 CanTargetMinefieldEruption(struct CardEffectArgs *args, u16 target);
enum EffectHandlerStep EffectMinefieldEruption(struct CardEffectArgs *args)
{
    s32 i;
    s32 count = 0;
    if (!args->negated) {
        CleanupCardActions();
        for (i = 0; i <= 4; i++) {
            u32 location = TargetSelect.field[args->player][i];
            if (CanTargetMinefieldEruption(args, location)) {
                count++;
                SendCardToGraveyard(
                    location, CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                    args->location);
            }
        }
        InflictDamage(OPPONENT(args->player), count * 1000);
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
