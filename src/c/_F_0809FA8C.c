#include "global.h"
#include "structs/RoomState.h"

void AdvanceTime(void);

u32 F_0809FA8C(void) {
    AdvanceTime();
    RoomState.wait_frames = 30;
    RoomState.command_started = 0;
    RoomState.unk_154_7 = 0;
    return 1;
}
