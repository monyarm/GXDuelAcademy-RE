#include "global.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDestroyOpponentSpellTraps(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        CleanupCardActions();
        for (i = 0; i <= 10; i++) {
            s32 opponent = OPPONENT(args->player);
            u32 location = TargetSelect.field[opponent][i];
            if (location != LOCATION_NONE && CanTargetOpponentSpellTraps(args, location))
                SendCardToGraveyard(location,
                                    CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                        CARD_DESTINATION_GRAVEYARD,
                                    args->location);
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
