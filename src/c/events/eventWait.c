#include "global.h"
#include "structs/RoomState.h"

/* waits a number of frames */
s32 EventWait(const u16 *args) {
    if (!RoomState.command_started) {
        RoomState.wait_frames = args[0];
        RoomState.command_started = 1;
    }
    if (--RoomState.wait_frames) return 0;
    return 1;
}
