#include "global.h"

u16 GetFlag(u32 flag);

/* how many of the 11 puzzle levels are open: see UpdatePuzzleUnlocks */
s32 CountPuzzleLevels(void) {
    if (GetFlag(81)) return 11;
    if (GetFlag(80)) return 9;
    return 7;
}
