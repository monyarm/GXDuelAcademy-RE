#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"

DEFINE_RUN_STEPS(RunDeckList, deck_list_steps, SysState.step_1, RESET_STEPS_FROM_2())
