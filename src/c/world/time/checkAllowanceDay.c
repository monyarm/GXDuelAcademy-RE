#include "global.h"
#include "event_ids.h"
#include "game/screen.h"
#include "structs/SaveData.h"

s32 CheckAllowanceDay(void) {
    if (SaveData.player.dorm == DORM_OBELISK || SaveData.player.rank <= 2u) {
        SysState.event = EVENT_LETTER_FROM_HOME;
        NextScreen = RunRoom;
    }
    return 0;
}
