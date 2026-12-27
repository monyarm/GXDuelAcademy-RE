#include "global.h"

s32 ClearTestResultsDisplay(void) {
    REG_DISPCNT = 0;
    BgResetOffsets();
    return 1;
}
