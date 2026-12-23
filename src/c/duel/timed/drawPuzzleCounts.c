#include "global.h"
#include "structs/TimedDuelScreen.h"

void DrawPuzzlesSolved(u16 x, u16 y, u16 number);

/* draws five rows that slide out to the right, the lowest first; the chosen one stays */
void DrawPuzzleCounts(u16 time, s32 chosen) {
    s32 row;

    for (row = 0; row < 5; row++) {
        u16 x = 0;
        u16 number = (TimedDuelScreen.first_entry + row) % TimedDuelScreen.entry_count;

        if (chosen != row && time > (5 - row) * 8) x = (time - (5 - row) * 8) * 12;
        if (x < 240) DrawPuzzlesSolved(x + 184, row * 24 + 34, number);
    }
}
