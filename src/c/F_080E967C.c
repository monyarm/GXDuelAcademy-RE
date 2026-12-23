#include "global.h"
#include "game/bg.h"
#include "structs/TimedDuelScreen.h"

void F_080E95CC(void);
u16 F_080E9654(void);
void CountPuzzlesSolved(void);
void PlayMusic(u32 song);
void F_080EB160(void);
void F_080EA7DC(void);
void F_080EA6E4(u32);

s32 F_080E967C(void) {
    FastClearMemory(&TimedDuelScreen, sizeof TimedDuelScreen);
    F_080E95CC();
    TimedDuelScreen.entry_count = (u8)F_080E9654();
    CountPuzzlesSolved();
    PlayMusic(4);
    F_080EB160();
    F_080EA7DC();
    F_080EA6E4(0x110);
    TimedDuelScreen.chosen_entry = 5;
    return 1;
}
