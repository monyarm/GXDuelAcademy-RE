#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

s32 Div(s32, s32);

/* but never to 100 */
u32 GetExamTimePercent(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 percent, questions;

    if (screen->time_limit == 0 || (questions = HIGH_BYTE(screen->progress)) == 0) percent = 0;
    else {
        percent = Div(screen->time_score * 100 << 8, screen->time_limit * questions);
        if (percent <= 0x62FF && (percent & 0xFF)) percent = (percent >> 8) + 1;
        else percent >>= 8;
    }
    return percent;
}
