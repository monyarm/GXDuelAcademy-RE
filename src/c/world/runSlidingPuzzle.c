#include "global.h"
#include "structs/TimedDuelScreen.h"
void RunChosenPuzzle(void);
s32 SlideInPuzzleLevels(void);
void DrawPuzzleLevels(u32);
void ChoosePuzzleLevel(void);
void ClosePuzzleLevel(void);
void OpenPuzzleLevel(void);
void ChoosePuzzle(void);
s32 SlideOutPuzzleLevels(void);

/* the puzzle's steps: slide in, .., slide out */
s32 RunSlidingPuzzle(void) {
    if (TimedDuelScreen.puzzle_open) {
        RunChosenPuzzle();
    } else {
        switch (TimedDuelScreen.puzzle_step) {
            case 0:
                if (SlideInPuzzleLevels()) {
                    TimedDuelScreen.chosen_entry = 0;
                    TimedDuelScreen.puzzle_step = 1;
                    DrawPuzzleLevels(1);
                } else {
                    DrawPuzzleLevels(0);
                }
                break;
            case 1:
                ChoosePuzzleLevel();
                break;
            case 2:
                ClosePuzzleLevel();
                break;
            case 3:
                OpenPuzzleLevel();
                break;
            case 4:
                ChoosePuzzle();
                break;
            case 5:
                if (SlideOutPuzzleLevels()) return 1;
                DrawPuzzleLevels(0);
                break;
        }
    }
    return 0;
}
