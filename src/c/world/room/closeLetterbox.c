#include "global.h"
#include "game/save.h"
#include "structs/EventWork.h"
#include "structs/SaveData.h"

/* to its middle line, over EventWork.frames_left; 1 at the end */
s32 CloseLetterbox(void) {
    s32 height, darkness;

    EventWork.frames_left -= SAVE_ANIMATION_SPEED + 1;
    EventWork.frames_left = EventWork.frames_left < 0 ? 0 : EventWork.frames_left;
    height = Div(EventWork.frames_left * 8, 20);
    darkness = Div(EventWork.frames_left * 8, 20);
    REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_WIN0V = WINDOW_RANGE_BYTES(88 - height, height + 88);
    REG_BLDY = darkness;
    if (EventWork.frames_left == 0) {
        REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
        REG_WINOUT = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
        REG_WIN0H = WINDOW_RANGE(0, 240);
        REG_WIN0V = WINDOW_RANGE(0, 160);
        REG_DISPCNT &= ~DISPCNT_WIN0;
        REG_BLDCNT = BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BLDY = 0;
        return 1;
    } else return 0;
}
