#include "global.h"
#include "structs/SysState.h"

s32 StartNewGame(void) {
    *((u16 *)&REG_DISPCNT) = 0;
    BgResetOffsets();
    SysState.step_1 = 14;
    SysState.resume_day_music = 1;
    StopMusic();
    ClearDayEvent();
    return 1;
}
