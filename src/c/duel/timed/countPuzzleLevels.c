#include "global.h"
#include "flags.h"

u16 GetFlag(enum Flag flag);

/* how many of the 11 puzzle levels are open: see UpdatePuzzleUnlocks */
s32 CountPuzzleLevels(void) {
    if (GetFlag(FLAG_ALL_TUTORIALS)) return 11;
    if (GetFlag(FLAG_MORE_TUTORIALS)) return 9;
    return 7;
}
