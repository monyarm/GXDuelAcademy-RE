#include "global.h"
#include "structs/SysState.h"

s32 EraseSaveData(void) {
    StartNewSave();
    SysState.new_game = 0;
    return 1;
}
