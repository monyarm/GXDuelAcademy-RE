#include "global.h"
#include "game/gfx.h"
#include "structs/EndingScreen.h"

/* the two texts fade in, stay, brighten to white and back, and fade out */
s32 AnimateCongratulations(void) {
    switch (EndingScreen.substep) {
        case 0:
            EndingScreen.count++;
            REG_BLDALPHA = BLEND_WEIGHTS(EndingScreen.count >> 1, BLEND_FULL - (EndingScreen.count >> 1));
            if (EndingScreen.count > 31) {
                REG_WIN1V = WINDOW_RANGE(32, 60);
                REG_WIN0V = WINDOW_RANGE(60, 88);
                REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
        case 1:
            EndingScreen.count++;
            REG_BLDALPHA = BLEND_WEIGHTS(EndingScreen.count >> 1, BLEND_FULL - (EndingScreen.count >> 1));
            if (EndingScreen.count > 31) {
                REG_WIN1V = WINDOW_RANGE(32, 88);
                REG_WIN0V = WINDOW_RANGE(88, 120);
                REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
        case 2:
            if (++EndingScreen.count > 63) {
                REG_BLDCNT = BLDCNT_WHITE | BLDCNT_ALL | BLDCNT_BACKDROP;
                REG_BLDY = 16;
                REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1);
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
        case 3:
            EndingScreen.count = 0;
            EndingScreen.substep++;
            return 0;
        case 4:
            REG_BLDY = 16 - (EndingScreen.count >> 2);
            if (EndingScreen.count++ > 63) {
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
        case 5:
            if (++EndingScreen.count > 95) {
                REG_BLDCNT = CONGRATULATIONS_BLEND;
                REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, 0);
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
        case 6:
            EndingScreen.count++;
            REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - (EndingScreen.count >> 1), EndingScreen.count >> 1);
            if (EndingScreen.count > 31) {
                REG_DISPCNT &= ~DISPCNT_BG2;
                REG_BLDCNT = 0;
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
        case 7:
            if (++EndingScreen.count > 63) {
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
    }
    return 1;
}
