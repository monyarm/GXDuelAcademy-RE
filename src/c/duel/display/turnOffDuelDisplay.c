#include "global.h"

s32 TurnOffDuelDisplay(void) {
    REG_DISPCNT = 0;
    BgResetOffsets();
    return 1;
}
