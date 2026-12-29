#include "global.h"
#include "game/credits.h"
#include "structs/EndingScreen.h"

extern const char *const *const credits_roll2[];
void FastClearMemory(void *dst, s32 size);

/* returns 1 after the last block */
s32 ScrollCreditsProducers(void) {
    const char *const *lines;

    while ((lines = credits_roll2[EndingScreen.count]) != NULL) {
        if (lines[EndingScreen.line] != NULL && EndingScreen.timer % 96u == 0) {
            DRAW_CREDITS_LINE(lines[EndingScreen.line], if (EndingScreen.line == 0) color = TEXT_YELLOW);
            return 0;
        }
        if (EndingScreen.rows_after < 8) ScrollInEmptyCreditsLine();
        else NEXT_CREDITS_BLOCK();
        return 0;
    }
    EndingScreen.scrolling = 0;
    FastClearMemory(CREDITS_MAP, 0x800);
    EndingScreen.rows_after = 0;
    return 1;
}
