#include "global.h"
#include "structs/SaveData.h"
#include "gba/syscall.h"
#include "game/event.h"
#include "game/save.h"
#include "structs/RoomState.h"

s32 ShiftRoomForOptions(void) {
    EventWork.frames_left -= SAVE_ANIMATION_SPEED + 1;
    EventWork.frames_left = EventWork.frames_left < 0 ? 0 : EventWork.frames_left;
    RoomState.scroll_y = Div((20 - EventWork.frames_left) * 24, 20);
    if (EventWork.frames_left == 0) return 1;
    return 0;
}
