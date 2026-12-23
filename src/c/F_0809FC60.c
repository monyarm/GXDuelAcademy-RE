#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 F_080CCEAC(void);

s32 F_0809FC60(void) {
    SysState.unk_21E = F_080E67A4();
    SaveData.room = 0;
    F_080E17E0(F_080CCEAC);
    return 0;
}
