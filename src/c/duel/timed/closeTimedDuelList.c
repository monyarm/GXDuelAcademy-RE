#include "global.h"
#include "structs/SysState.h"
#include "game/screen.h"

s32 CloseTimedDuelList(void) {
    SysState.unk_224_23 = 0;
    STOP_SCREEN();
    return 1;
}
