#include "global.h"
#include "game/title_screen.h"
#include "structs/SysState.h"

s32 StartNewGame(void) {
    *((u16 *)&REG_DISPCNT) = 0;
    BgResetOffsets();
    END_TITLE_STEP_WITH(TITLE_STEP_OVER);
    SysState.resume_day_music = 1;
    StopMusic();
    ClearDayEvent();
    return 1;
}
