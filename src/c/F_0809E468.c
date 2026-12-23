#include "global.h"
#include "structs/SysState.h"

void F_0809C8FC(void);

s32 F_0809E468(void) {
    if (!SysState.unk_222_0) F_0809C8FC();
    else SysState.unk_1F0_22 = 0;
    return 1;
}
