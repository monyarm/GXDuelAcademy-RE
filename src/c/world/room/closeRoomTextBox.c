#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

void ScrollTextBoxMap(s32 rows);

/* slides the text box shut: countdown is what is left of its height, in 1/256 tiles; 1 once it is shut */
s32 CloseRoomTextBox(void) {
    struct Dialogue *dialogue = SysState.dialogue;
    s32 rows, pixels, moved;

    if (dialogue == NULL) return 1;
    if (!dialogue->unk_198_0) {
        dialogue->column = 0;
        dialogue->line = 0;
        dialogue->row = 0;
        dialogue->countdown = ((dialogue->size >> 8) - 2) << 8;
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
        if ((u16)dialogue->countdown >> 8 != 0) goto open;
    }
    if (dialogue->unk_198_2) dialogue->step = 7;
    else dialogue->step = 0;
    return 1;
open:
    return 0;
}
