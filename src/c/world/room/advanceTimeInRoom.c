#include "global.h"
#include "structs/RoomState.h"

void AdvanceTime(void);

u32 AdvanceTimeInRoom(void) {
    AdvanceTime();
    RoomState.wait_frames = 30;
    RoomState.command_started = 0;
    RoomState.work_cleared = 0;
    return 1;
}
