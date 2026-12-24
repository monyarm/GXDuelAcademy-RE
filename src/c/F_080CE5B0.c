#include "global.h"
#include "game/screen.h"
#include "structs/SaveData.h"

s32 F_080CE5B0(void) {
    if (SaveData.player.dorm == DORM_OBELISK || SaveData.player.rank <= 2u) {
        SysState.unk_212 = 0x4C6;
        NextScreen = RunRoom;
    }
    return 0;
}
