#include "global.h"
#include "audio_ids.h"
#include "game/bg.h"
#include "structs/TimedDuelScreen.h"

void UpdatePuzzleUnlocks(void);
u16 CountPuzzleLevels(void);
void CountPuzzlesSolved(void);
void PlayMusic(enum Music song);
void LoadPuzzleScreenGraphics(void);
void DrawPuzzleLevelMaps(void);
void StartLineScroll(u32);

/* with no level chosen yet */
s32 InitPuzzleScreen(void) {
    FastClearMemory(&TimedDuelScreen, sizeof TimedDuelScreen);
    UpdatePuzzleUnlocks();
    TimedDuelScreen.entry_count = CountPuzzleLevels();
    CountPuzzlesSolved();
    PlayMusic(MUSIC_DUEL_PUZZLE);
    LoadPuzzleScreenGraphics();
    DrawPuzzleLevelMaps();
    StartLineScroll(272);
    TimedDuelScreen.chosen_entry = 5;
    return 1;
}
