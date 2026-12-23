#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

/* action 80: negate the link at the end of the chain */
void NegateChainLink(void) {
    if ((!SysState.unk_208_3 || !DUEL_FIELD->select.turn_player) && EffectContext.chain.length > 1u) {
        struct CardEffectArgs *link = &EffectContext.chain.links[EffectContext.chain.length - 2];
        link->negated = 1;
        if (ActionQueue.current.params[0]) link->unk_2_4 = 1;
    }
    ActionQueue.running = 0;
}
