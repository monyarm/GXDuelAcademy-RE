#include "global.h"
#include "game/action.h"

void ShowDuelistSpeaking(u32, u32);

DEFINE_TWO_STEP_ACTION(ActionDuelistSpeaks,
                       ShowDuelistSpeaking(ActionQueue.current.params[0], ACTION_PARAM_WORD(1)))
