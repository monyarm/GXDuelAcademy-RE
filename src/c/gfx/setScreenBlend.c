#include "global.h"
#include "structs/SysState.h"

void SetScreenBlend(u16 blend) {
    SysState.fade = 31;
    REG_BLDCNT = blend;
    REG_BLDY = SysState.fade;
}
