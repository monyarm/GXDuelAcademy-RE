#include "global.h"
#include "structs/SysState.h"

void ClearScreenFade(void) {
    SysState.fade = 0;
    REG_BLDCNT = 0;
    REG_BLDY = 0;
}
