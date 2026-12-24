#include "global.h"
#include "structs/RoomState.h"

u16 RunEventCommand(void);

u32 F_080A1EF0(void) {
    u16 result = RunEventCommand();
    u32 i;

    if (result == 1) {
        for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        RoomState.command_started = 0;
    }
    return result;
}
