#include "global.h"
#include "rooms.h"
#include "game/event.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 F_0809FCA0(void);

extern s32 (*UnkRam_03001800)(void);

s32 F_080CE5F8(void) {
    struct SaveData *save = &SaveData;

    if (GetFlag(83) == 1) {
        save->room = 6;
        SysState.unk_212 = 0x3F4;
        UnkRam_03001800 = F_0809FCA0;
    }
    return 0;
}
