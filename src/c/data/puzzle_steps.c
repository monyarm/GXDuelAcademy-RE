#include "global.h"
#include "game/steps.h"

u16 FadeInPuzzleScreen(void);
u16 RunSlidingPuzzle(void);
u16 FadeOutPuzzleScreen(void);
u16 StopPuzzleScreen(void);

/* RunPuzzleScreen, whose last step starts another screen */
const StepFunc puzzle_steps[] = {
    FadeInPuzzleScreen,
    RunSlidingPuzzle,
    FadeOutPuzzleScreen,
    StopPuzzleScreen,
};
