#include "global.h"

s32 RestoreDuelDisplayAnimations(void) {
    s32 v0;
    if (TurnOffDuelDisplayStep() == 0) {
        v0 = 0;
    } else {
        RestoreAnimationOptions();
        v0 = 1;
    }
    return v0;
}
