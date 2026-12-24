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
    lines = dialogue->size >> 9;
    last = lines - 1;
    if (!dialogue->unk_198_0) {
        dialogue->column = 0;
        dialogue->line = Mod(dialogue->line + 1, last);
        if (dialogue->row < (u32)(lines - 2)) {
            dialogue->row++;
            dialogue->countdown = 0;
        } else dialogue->countdown = 2 << 8;
        dialogue->unk_198_0 = 1;
    }
    rows = (u16)dialogue->countdown >> 8;
    if (rows != 0) {
        pixels = (u8)dialogue->countdown;
        moved = 0;
        pixels = (u16)dialogue->speed + pixels;
        while (pixels > 15) {
            pixels -= 16;
            moved++;
        }
        rows -= moved;
        if (rows < 0) rows = 0;
        dialogue->countdown = (u8)pixels | (u8)rows << 8;
        ScrollTextBoxMap(moved);
        if ((u16)dialogue->countdown >> 8 != 0) return 0;
    }
    dialogue->step = 0;
    return 1;
}
