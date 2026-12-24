#include "global.h"
#include "structs/SysState.h"

void F_0809C8FC(void);

s32 F_0809E468(void) {
    if (!SysState.date_shown) F_0809C8FC();
    else SysState.step_1 = 0;
    return 1;
}
