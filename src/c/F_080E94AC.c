#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 F_080E94AC(void) {
    if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
        SysState.step_1 = 0xFF;
        return 1;
    }
    return 0;
}
