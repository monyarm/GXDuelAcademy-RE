#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 RunDay(void);

s32 F_0809FC60(void) {
    SysState.unk_21E = F_080E67A4();
    SaveData.room = 0;
    StartScreen(RunDay);
    return 0;
}
