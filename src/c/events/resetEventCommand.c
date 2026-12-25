#include "global.h"
#include "structs/RoomState.h"

void ResetEventCommand(void) {
    u32 i;

    RoomState.command_started = 0;
    RoomState.work_cleared = 0;
    for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
}
