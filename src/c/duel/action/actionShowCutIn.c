#include "global.h"
#include "game/action.h"

void ShowCutIn(u32, u32);

DEFINE_TWO_STEP_ACTION(ActionShowCutIn, ShowCutIn(ActionQueue.current.params[0], ACTION_PARAM_WORD(1)))
