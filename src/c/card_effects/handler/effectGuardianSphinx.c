#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

EffectHandlerStep16 EffectTurnFaceDown(struct CardEffectArgs *args, u32 target);
EffectHandlerStep16 EffectGuardianSphinx(struct CardEffectArgs *args, u32 target) {
    s32 i;
    if (!args->negated) {
        if (args->event != CARD_EFFECT_EVENT_FLIP_SUMMONED) return EffectTurnFaceDown(args, target);
        CleanupCardActions();
        for (i = 0; i <= 4; i++) {
            s32 opponent = OPPONENT(args->player);
            u32 location = DUEL_FIELD->select.field[opponent][i];
            if (location != LOCATION_NONE) {
                if (IS_TOKEN_SLOT(LOCATION_SLOT(location)))
                    SendCardToGraveyard(location, CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_GRAVEYARD,
                                        args->location);
                else
                    SendCardToGraveyard(location, CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_HAND,
                                        args->location);
            }
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
