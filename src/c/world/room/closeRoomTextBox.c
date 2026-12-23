#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1C8.h"

void ScrollTextBoxMap(s32 rows);

/* slides the text box shut: unk_18 is what is left of its height, in 1/256 tiles; 1 once it is shut */
s32 CloseRoomTextBox(void) {
    struct Unk1C8 *dialogue = SysState.unk_1C8;
    s32 rows, pixels, moved;

    if (dialogue == NULL) return 1;
    if (!dialogue->unk_198_0) {
        dialogue->unk_144[4] = 0;
        dialogue->unk_144[2] = 0;
        dialogue->unk_144[3] = 0;
        dialogue->unk_18 = ((dialogue->unk_12 >> 8) - 2) << 8;
        dialogue->unk_198_0 = 1;
    }
    rows = (u16)dialogue->unk_18 >> 8;
    if (rows != 0) {
        pixels = (u8)dialogue->unk_18;
        moved = 0;
        pixels = (u16)dialogue->unk_150 + pixels;
        while (pixels > 15) {
            pixels -= 16;
            moved++;
        }
        rows -= moved;
        if (rows < 0) rows = 0;
        dialogue->unk_18 = (u8)pixels | (u8)rows << 8;
        ScrollTextBoxMap(moved);
        if ((u16)dialogue->unk_18 >> 8 != 0) goto open;
    }
    if (dialogue->unk_198_2) dialogue->step = 7;
    else dialogue->step = 0;
    return 1;
open:
    return 0;
}
