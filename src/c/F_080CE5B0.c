#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern void (*UnkRam_03001800)(void);

void F_0809FCA0(void);

s32 F_080CE5B0(void) {
    if (SaveData.dorm == DORM_OBELISK || SaveData.rank <= 2u) {
        SysState.unk_212 = 0x4C6;
        UnkRam_03001800 = F_0809FCA0;
    }
    return 0;
}
