#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

u16 GetExamChoiceX(u32 choice);

void MoveChoiceFrame(u32 choice) {
    struct ExamScreen *screen = SysState.exam_screen;

    screen->frame_from_x = screen->frame_x;
    screen->frame_from_y = screen->frame_y;
    screen->frame_to_x = GetExamChoiceX(choice);
    screen->frame_to_y = 90;
    screen->move_frames = 10;
    screen->move_timer = 10;
    screen->choice_moving = 1;
}
