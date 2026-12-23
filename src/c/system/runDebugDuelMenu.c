#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"

DEFINE_RUN_STEPS(RunDebugDuelMenu, debug_duel_steps, SysState.step_2, RESET_STEPS_FROM_3())
