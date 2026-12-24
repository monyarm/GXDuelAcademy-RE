#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

/* scrolls the picture: right, down, back left, and from the start again */
void ScrollExamPictureAround(void) {
    struct ExamScreen *state = SysState.exam_screen;
    u16 size = state->question_height;
    s32 overhang = size - 64;
    s32 x, time;

    if (overhang <= 0) return;
    time = state->picture_scroll + 16;
    x = 0;
    state->picture_scroll = time;
    if (state->picture_scroll > 0x3BF) {
        s32 end, position;
        s32 width;

        if (state->picture_scroll < ((width = size - 48) * 2 + 60) * 16) {
            position = (state->picture_scroll - 0x3C0) >> 5;
            state->scroll_x = x;
            state->scroll_y = position & 0xFF;
            return;
        }
        end = (width * 2 + 120) * 16;
        if (state->picture_scroll < end) {
            state->scroll_x = x;
            state->scroll_y = width;
            return;
        }
        if (state->picture_scroll < width * 64 + 0x780) {
            position = (state->picture_scroll - end) >> 5;
            state->scroll_x = x;
            state->scroll_y = overhang - (position - 16);
            return;
        }
        state->picture_scroll = 0;
    }
    state->scroll_x = x;
    state->scroll_y = x;
}
