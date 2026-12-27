#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 RunDay(void);

s32 GoToNextPartOfDay(void) {
    SysState.days_passed = AdvanceTime();
    SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
    StartScreen(RunDay);
    return 0;
}
