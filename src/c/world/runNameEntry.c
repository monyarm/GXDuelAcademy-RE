#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"

DEFINE_RUN_STEPS(F_080A9534, name_entry_steps, SysState.step_1, RESET_STEPS_FROM_2())

s32 F_080A95BC(void) {
    return 0;
}
