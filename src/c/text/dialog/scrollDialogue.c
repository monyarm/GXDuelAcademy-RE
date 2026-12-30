#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

void ScrollTextBoxMap(s32 rows);
s32 Mod(s32 a, s32 b);

/* scrolls the text box on by a line; 1 once it stands still */
s32 ScrollDialogue(void) {
    struct Dialogue *dialogue = SysState.dialogue;
    s32 rows, pixels, moved;
    u16 lines;
    s32 last;

    if (dialogue == NULL) return 1;
    lines = HIGH_BYTE(dialogue->size) / 2;
    last = lines - 1;
    if (!dialogue->step_started) {
        dialogue->column = 0;
        dialogue->line = Mod(dialogue->line + 1, last);
        if (dialogue->row < (u32)(lines - 2)) {
            dialogue->row++;
            dialogue->countdown = 0;
        } else dialogue->countdown = SCROLL_LEFT(2, 0);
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
        if (SCROLL_ROWS_LEFT(dialogue->countdown) != 0) return 0;
    }
    dialogue->step = DIALOGUE_STEP_BEFORE(DIALOGUE_STEP_FORMAT);
    return 1;
}
