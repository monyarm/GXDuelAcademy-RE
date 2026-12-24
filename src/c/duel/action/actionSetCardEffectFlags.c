#include "global.h"
#include "game/action.h"

void SetCardEffectFlags(u32, u32);

void ActionSetCardEffectFlags(void) {
    SetCardEffectFlags(ActionQueue.current.params[0], ACTION_PARAM_WORD(1));
    ActionQueue.running = 0;
}
