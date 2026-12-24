#include "global.h"
#include "game/event.h"
#include "structs/SaveData.h"

/* 1 once it is open */
s32 OpenMiddleWindow(void) {
    s32 width, dark, shown;

    EventWork.frames_left -= SAVE_ANIMATION_SPEED + 1;
    EventWork.frames_left = EventWork.frames_left < 0 ? 0 : EventWork.frames_left;
    shown = 20 - EventWork.frames_left;
    width = Div(shown * 120, 20);
    dark = Div(shown * 8, 20);
    REG_WIN0H = (u8)(width + 120) | (u8)(120 - width) << 8;
    REG_WIN0V = 0x88A0;
    REG_BLDY = dark;
    if (EventWork.frames_left == 0) return 1;
    return 0;
}
