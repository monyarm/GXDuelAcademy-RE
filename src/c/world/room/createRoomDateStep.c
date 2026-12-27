#include "global.h"
#include "game/room.h"
#include "structs/SysState.h"

void CreateRoomDate(void);

s32 CreateRoomDateStep(void) {
    if (!SysState.date_shown) CreateRoomDate();
    else NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_LOAD_SCREEN);
    return 1;
}
