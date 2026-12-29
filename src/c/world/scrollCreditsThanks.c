#include "global.h"
#include "game/credits.h"
#include "structs/EndingScreen.h"

extern const char *const *const credits_roll1[];
void FastClearMemory(void *dst, s32 size);

/* returns 1 after the last block and some empty lines */
s32 ScrollCreditsThanks(void) {
    const char *const *lines;

    while (credits_roll1[EndingScreen.count] != NULL) {
        lines = credits_roll1[EndingScreen.count];
        if (lines[EndingScreen.line] != NULL && EndingScreen.timer % 96u == 0) {
            DRAW_CREDITS_LINE(lines[EndingScreen.line], if (EndingScreen.count == 0) color = TEXT_GREEN;
                              else if (EndingScreen.line == 0) color = TEXT_CYAN);
        } else {
            if (EndingScreen.count == 0) EndingScreen.rows_after = 2;
            if (EndingScreen.rows_after >= 2) NEXT_CREDITS_BLOCK();
            else ScrollInEmptyCreditsLine();
        }
        return 0;
    }
    if (EndingScreen.rows_after < 8) {
        ScrollInEmptyCreditsLine();
        return 0;
    }
    EndingScreen.scrolling = 0;
    FastClearMemory(CREDITS_MAP, 0x800);
    EndingScreen.scroll_row = 0;
    EndingScreen.rows_after = 0;
    return 1;
}
