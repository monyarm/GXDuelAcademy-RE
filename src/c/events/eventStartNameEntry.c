#include "global.h"
#include "structs/RoomState.h"

s32 RunNameEntry(void);

s32 EventStartNameEntry(void) {
    if (!RoomState.command_started) RoomState.command_started = 1;
    RoomState.next_screen = RunNameEntry;
    return 1;
}
