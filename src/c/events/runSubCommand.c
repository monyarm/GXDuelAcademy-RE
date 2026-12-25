#include "global.h"
#include "game/event.h"

u16 RunSubCommand(u32 command, const u16 *args) {
    u16 result = RunEventCommand(command, args);
    u32 i;

    if (result == 1) {
        for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        RoomState.command_started = 0;
    }
    return result;
}
