#include "global.h"
#include "game/room.h"
#include "structs/SysState.h"

void F_0809C8FC(void);

s32 F_0809E468(void) {
    if (!SysState.date_shown) F_0809C8FC();
    else NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_LOAD_SCREEN);
    return 1;
}
