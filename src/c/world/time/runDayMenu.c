#include "global.h"
#include "structs/DayState.h"
#include "structs/SysState.h"

u16 F_080CBC28(void *sprites, u16, u32 *step, s32 *choice);
void F_080A7E04(void);
void F_080A80C0(void);

/* runs the day's menu; when it is done and the day goes on, starts the screen over at step 2 */
u32 RunDayMenu(void) {
    u32 step = SysState.step_2;
    s32 choice = DayState.choice;
    u16 done = F_080CBC28(DayState.sprites, DayState.unk_4, &step, &choice);

    SysState.step_2 = step;
    DayState.choice = choice;
    F_080A7E04();
    if (done == 1) {
        F_080A80C0();
        if (SysState.unk_21E != 0) {
            SysState.unk_222_0 = 0;
            SysState.step_1 = 2;
        }
    }
    return done;
}
