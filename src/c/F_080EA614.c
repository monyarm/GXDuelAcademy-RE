#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"

void F_080C8874(u32, u32, u32 frame, void *lines);

/* waves BG1 and BG2 for 60 frames */
s32 F_080EA614(void) {
    if (TimedDuelScreen.unk_1E++ >= 60) {
        REG_IME = 0;
        REG_IE &= ~IE_HBLANK;
        REG_IME = 1;
        REG_BG1HOFS = 0;
        REG_BG2HOFS = 0;
        TimedDuelScreen.unk_1E = 0;
        return 1;
    }
    F_080C8874(6, 3, TimedDuelScreen.unk_1E, &ScreenWork);
    return 0;
}
