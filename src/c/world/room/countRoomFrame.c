#include "global.h"
#include "structs/RoomState.h"

s32 CountRoomFrame(void) {
    s32 count = RoomState.frame_count;

    RoomState.frame_count = count + 1;
    return count + 1;
}
