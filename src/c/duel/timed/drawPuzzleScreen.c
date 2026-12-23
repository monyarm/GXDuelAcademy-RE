#include "global.h"
#include "structs/TimedDuelScreen.h"

void DrawPuzzleLevels(u16 shown);
void DrawPuzzles(u16 shown);

/* draws the list of the puzzles as its step needs it */
void DrawPuzzleScreen(void) {
    switch (TimedDuelScreen.puzzle_step) {
        case 0:
        case 5:
            DrawPuzzleLevels(0);
            break;
        case 1:
            DrawPuzzleLevels(1);
            break;
        case 4:
            DrawPuzzles(1);
            break;
    }
}
