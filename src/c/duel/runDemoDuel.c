#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"

DEFINE_RUN_STEPS_BY_INDEX(RunDemoDuel, demo_duel_steps, SysState.duel_step, SysState.duel_substep = 0)
