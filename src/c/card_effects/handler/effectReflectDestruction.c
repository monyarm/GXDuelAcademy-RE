#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

EffectHandlerStep16 EffectRaigeki(struct CardEffectArgs *args, u32 target);
EffectHandlerStep16 EffectDestroyOpponentSpellTraps(struct CardEffectArgs *args, u32 target);
EffectHandlerStep16 EffectReflectDestruction(struct CardEffectArgs *args, u32 target) {
    if (!args->negated && ConditionOnActivation(args, target)) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_NEGATE), 0);
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_ANTI_RAIGEKI:
            case CARD_WHITE_HOLE:
                return EffectRaigeki(args, target);
            case CARD_GRYPHON_WING:
                return EffectDestroyOpponentSpellTraps(args, target);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
