#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"

DEFINE_RUN_STEPS(F_080E7514, language_select_steps, SysState.step_2, RESET_STEPS_FROM_3())
