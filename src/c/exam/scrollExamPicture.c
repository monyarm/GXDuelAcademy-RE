#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void DrawQuestionColumn(void);

/* by a pixel, drawing the row that comes into view */
void ScrollExamPicture(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 row;

    screen->picture_scroll += 16;
    screen->scroll_x = (screen->picture_scroll >> 4) & 0xFF;
    screen->scroll_y = 0;
    row = ((screen->scroll_x + 240) & 0xFF) >> 3;
    while (row == screen->next_column) DrawQuestionColumn();
}
