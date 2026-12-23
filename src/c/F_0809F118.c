#include "global.h"
#include "game/save.h"
#include "structs/EventWork.h"
#include "structs/SaveData.h"

/* closes the window of the letterboxed picture to its middle line over EventWork.frames_left; 1 at the end */
s32 F_0809F118(void) {
    s32 height, darkness;

    EventWork.frames_left -= SAVE_ANIMATION_SPEED + 1;
    EventWork.frames_left = EventWork.frames_left < 0 ? 0 : EventWork.frames_left;
    height = Div(EventWork.frames_left * 8, 20);
    darkness = Div(EventWork.frames_left * 8, 20);
    REG_WIN0H = 240;
    REG_WIN0V = (u8)(height + 88) | (u8)(88 - height) << 8;
    REG_BLDY = darkness;
    if (EventWork.frames_left == 0) {
        REG_WININ = 0x3F3F;
        REG_WINOUT = 0x3F3F;
        REG_WIN0H = 240;
        REG_WIN0V = 160;
        REG_DISPCNT &= ~DISPCNT_WIN0;
        REG_BLDCNT = 0x3F3F;
        REG_BLDY = 0;
        return 1;
    } else return 0;
}
