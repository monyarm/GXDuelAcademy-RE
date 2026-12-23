#include "global.h"
#include "game/event.h"
#include "structs/SaveData.h"

/* closes the window around the middle of the screen; 1 once it is shut */
s32 F_080A16D4(void) {
    s32 width, dark;

    EventWork.frames_left -= SAVE_ANIMATION_SPEED + 1;
    EventWork.frames_left = EventWork.frames_left < 0 ? 0 : EventWork.frames_left;
    width = Div(EventWork.frames_left * 120, 20);
    dark = Div(EventWork.frames_left * 8, 20);
    REG_WIN0H = (u8)(width + 120) | (u8)(120 - width) << 8;
    REG_WIN0V = 0x88A0;
    REG_BLDY = dark;
    if (EventWork.frames_left == 0) return 1;
    return 0;
}
