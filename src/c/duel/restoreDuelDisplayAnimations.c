#include "global.h"

s32 RestoreDuelDisplayAnimations(void) {
    s32 restored;
    if (TurnOffDuelDisplayStep() == 0) {
        restored = 0;
    } else {
        RestoreAnimationOptions();
        restored = 1;
    }
    return restored;
}
