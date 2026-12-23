#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"

DEFINE_RUN_STEPS(F_080E8360, debug_duel_steps, SysState.step_2, RESET_STEPS_FROM_3())
