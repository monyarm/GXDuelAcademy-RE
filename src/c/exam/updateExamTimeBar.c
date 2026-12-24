#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void DrawExamTimeBar(void);

void UpdateExamTimeBar(void) {
    if (SysState.exam_screen->time_bar_shown) DrawExamTimeBar();
}
