#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/EffectContext.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
EffectHandlerStep16 EffectMinorGoblinOfficial(struct CardEffectArgs *args, u32 target) {
    if ((args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE)) {
        if (!args->negated) {
            if (!TestCardFlagAt(args->location, CARD_FLAG_UNK_11)) {
                InflictDamage(OPPONENT(args->player), 500);
            }
        }
        return EFFECT_HANDLER_STEP_DONE;
    } else {
        return (EffectHandlerStep16)EffectPassive(args, target);
    }
}
