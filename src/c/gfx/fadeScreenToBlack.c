#include "global.h"
#include "structs/SysState.h"

void FadeScreenToBlack(void) {
    SysState.fade = 31;
    REG_BLDCNT =
        BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
    REG_BLDY = SysState.fade;
}
