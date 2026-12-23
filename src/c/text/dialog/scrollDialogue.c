#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1C8.h"

void ScrollTextBoxMap(s32 rows);
s32 Mod(s32 a, s32 b);

/* scrolls the text box on by a line; 1 once it stands still */
s32 ScrollDialogue(void) {
    struct Unk1C8 *dialogue = SysState.unk_1C8;
    s32 rows, pixels, moved;
    u16 lines;
    s32 last;

    if (dialogue == NULL) return 1;
    lines = dialogue->unk_12 >> 9;
    last = lines - 1;
    if (!dialogue->unk_198_0) {
        dialogue->unk_144[4] = 0;
        dialogue->unk_144[2] = Mod(dialogue->unk_144[2] + 1, last);
        if (dialogue->unk_144[3] < (u32)(lines - 2)) {
            dialogue->unk_144[3]++;
            dialogue->unk_18 = 0;
        } else dialogue->unk_18 = 2 << 8;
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
        if ((u16)dialogue->unk_18 >> 8 != 0) return 0;
    }
    dialogue->step = 0;
    return 1;
}
