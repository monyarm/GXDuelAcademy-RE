#include "global.h"
#include "structs/SysState.h"

s32 EraseSaveData(void) {
    StartNewSave();
    SysState.unk_202_0 = 0;
    return 1;
}
