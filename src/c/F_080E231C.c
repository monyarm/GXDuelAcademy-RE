#include "global.h"
#include "structs/SysState.h"

void F_080E231C(u16 blend) {
    SysState.fade = 31;
    REG_BLDCNT = blend;
    REG_BLDY = SysState.fade;
}
