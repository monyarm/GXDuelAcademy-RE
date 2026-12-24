#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "game/credits.h"
#include "structs/EndingScreen.h"

void DrawEndingTextRow(s32 row, s32 line, u16 blank);

/* every 96 frames an empty line follows the last one */
void ScrollInEmptyCreditsLine(void) {
    s32 row;

    if (EndingScreen.timer % 96u) return;
    InitTextCanvas(30, 2);
    TextState.pixels_4bpp = 1;
    CopyTextToBg(CREDITS_LINE_TILES(EndingScreen.lines_drawn & 7), 0);
    TextState.pixels_4bpp = 0;
    row = EndingScreen.scroll_row + 20;
    row %= 32;
    DrawEndingTextRow(row, EndingScreen.lines_drawn & 7, 0);
    EndingScreen.lines_drawn++;
    EndingScreen.scroll_row += 3;
    EndingScreen.rows_after++;
}
