#include "global.h"
#include "game/credits.h"
#include "structs/EndingScreen.h"

void CallsFastClearMemory(void *dst, u32 size);
void DrawEndingTextRow(s32 row, s32 line, u16 blank);

/* the lines on the canvas, in the middle of the screen */
void ShowCreditsLines(void) {
    s32 top, y, line;

    CallsFastClearMemory(CREDITS_MAP, 0x800);
    top = EndingScreen.line * 3 - EndingScreen.blank_lines;
    top = (20 - top) / 2;
    line = 0;
    if (line < EndingScreen.line) {
        y = top;
    next: /* as a loop statement, agbcc would keep the struct's address in a register */
        DrawEndingTextRow(y, line, 0);
        y += 3;
        line++;
        if (line < EndingScreen.line) goto next;
    }
}
