#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

/* 1 at the end */
s32 WaitExamTimer(void) {
    if (--SysState.exam_screen->timer == 0) return 1;
    return 0;
}
