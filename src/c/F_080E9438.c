#include "global.h"
#include "structs/SysState.h"

s32 F_080E9438(void) {
    StartNewSave();
    SysState.unk_202_0 = 0;
    return 1;
}
