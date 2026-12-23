#include "global.h"
#include "game/bg.h"
#include "structs/TimedDuelScreen.h"

void UpdatePuzzleUnlocks(void);
u16 CountPuzzleLevels(void);
void CountPuzzlesSolved(void);
void PlayMusic(u32 song);
void F_080EB160(void);
void DrawPuzzleLevelMaps(void);
void F_080EA6E4(u32);

/* loads the puzzle list, with no level chosen yet */
s32 InitPuzzleScreen(void) {
    FastClearMemory(&TimedDuelScreen, sizeof TimedDuelScreen);
    UpdatePuzzleUnlocks();
    TimedDuelScreen.entry_count = CountPuzzleLevels();
    CountPuzzlesSolved();
    PlayMusic(4);
    F_080EB160();
    DrawPuzzleLevelMaps();
    F_080EA6E4(272);
    TimedDuelScreen.chosen_entry = 5;
    return 1;
}
