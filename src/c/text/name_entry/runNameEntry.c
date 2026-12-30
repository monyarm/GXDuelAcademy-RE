#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"

DEFINE_RUN_STEPS(RunNameEntry, name_entry_steps, SysState.step_1, RESET_STEPS_FROM_2())

s32 NameEntryStub(void) {
    return 0;
}
