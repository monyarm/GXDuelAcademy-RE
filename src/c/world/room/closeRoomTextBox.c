#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

void ScrollTextBoxMap(s32 rows);

/* slides the text box shut: 1 once it is shut */
s32 CloseRoomTextBox(void) {
    struct Dialogue *dialogue = SysState.dialogue;
    s32 rows, pixels, moved;

    if (dialogue == NULL) return 1;
    if (!dialogue->step_started) {
        dialogue->column = 0;
        dialogue->line = 0;
        dialogue->row = 0;
        dialogue->countdown = SCROLL_LEFT(HIGH_BYTE(dialogue->size) - 2, 0);
        dialogue->step_started = 1;
    }
    rows = SCROLL_ROWS_LEFT(dialogue->countdown);
    if (rows != 0) {
        pixels = SCROLL_PIXELS(dialogue->countdown);
        moved = 0;
        pixels = TEXT_SPEED_PIXELS(dialogue->speed) + pixels;
        while (pixels > 15) {
            pixels -= 16;
            moved++;
        }
        rows -= moved;
        if (rows < 0) rows = 0;
        dialogue->countdown = SCROLL_LEFT(rows, pixels);
        ScrollTextBoxMap(moved);
        if (SCROLL_ROWS_LEFT(dialogue->countdown) != 0) goto open;
    }
    if (dialogue->run_function_after_close) dialogue->step = 7;
    else dialogue->step = 0;
    return 1;
open:
    return 0;
}
