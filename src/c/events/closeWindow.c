#include "global.h"
#include "game/event.h"
#include "structs/SaveData.h"

/* 1 once it is shut */
s32 CloseMiddleWindow(void) {
    s32 width, dark;

    EventWork.frames_left -= SAVE_ANIMATION_SPEED + 1;
    EventWork.frames_left = EventWork.frames_left < 0 ? 0 : EventWork.frames_left;
    width = Div(EventWork.frames_left * 120, 20);
    dark = Div(EventWork.frames_left * 8, 20);
    REG_WIN0H = WINDOW_RANGE_BYTES(120 - width, width + 120);
    REG_WIN0V = WINDOW_RANGE(136, 160);
    REG_BLDY = dark;
    if (EventWork.frames_left == 0) return 1;
    return 0;
}
