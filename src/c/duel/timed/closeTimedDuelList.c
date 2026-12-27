#include "global.h"
#include "structs/SysState.h"
#include "game/screen.h"

s32 CloseTimedDuelList(void) {
    SysState.timed_duel_selected = 0;
    STOP_SCREEN();
    return 1;
}
