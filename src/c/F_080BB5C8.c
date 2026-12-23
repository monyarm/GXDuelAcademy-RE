#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"

DEFINE_RUN_STEPS(F_080BB5C8, deck_edit_steps, SysState.step_3, SysState.step_4 = 0)
