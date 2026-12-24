#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 RunDay(void);

s32 GoToNextPartOfDay(void) {
    SysState.days_passed = AdvanceTime();
    SaveData.room = 0;
    StartScreen(RunDay);
    return 0;
}
