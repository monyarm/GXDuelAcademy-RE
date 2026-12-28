#include "global.h"
#include "structs/SysState.h"

s32 RunPackOpeningAnimation(void);

s32 RunOpenedPackPage(void) {
    if (RunPackOpeningAnimation()) return 1;
    if (SysState.keys_pressed & KEY_B) return 1;
    return 0;
}
