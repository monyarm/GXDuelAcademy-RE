#include "global.h"
#include "game/screen.h"
#include "structs/SaveData.h"

s32 CheckClassDay(void) {
    if (SaveData.player.dorm == DORM_OBELISK || SaveData.player.rank <= 2u) {
        SysState.event = 1222;
        NextScreen = RunRoom;
    }
    return 0;
}
