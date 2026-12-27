#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

/* action 80: the link at the end of the chain */
void NegateChainLink(void) {
    if ((!SysState.duel_linked || !DUEL_FIELD->select.turn_player) && EffectContext.chain.length > 1u) {
        struct CardEffectArgs *link = &EffectContext.chain.links[EffectContext.chain.length - 2];
        link->negated = 1;
        if (ActionQueue.current.params[0]) link->goes_to_graveyard = 1;
    }
    ActionQueue.running = 0;
}
