#include "global.h"
#include "structs/SysState.h"
#include "game/screen.h"

s32 F_080C93F0(void) {
    SysState.unk_224_23 = 0;
    STOP_SCREEN();
    return 1;
}
