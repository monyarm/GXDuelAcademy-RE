#include "global.h"
#include "structs/DayState.h"
#include "structs/SysState.h"

u16 ShowDate(struct Sprite **sprites, u16 count, u32 *step, s32 *timer);

/* shows the date; if more days have passed, starts over at step 2 to show the next */
u32 RunDateDisplay(void) {
    u32 step = SysState.step_2;
    s32 timer = DayState.timer;
    u16 done = ShowDate(DayState.sprites, DayState.sprite_count, &step, &timer);

    SysState.step_2 = step;
    DayState.timer = timer;
    DrawSprites();
    if (done == 1) {
        CloseSprites();
        if (SysState.days_passed != 0) {
            SysState.date_shown = 0;
            SysState.step_1 = 2;
        }
    }
    return done;
}
