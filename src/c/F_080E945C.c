#include "global.h"
#include "structs/SysState.h"

s32 F_080E945C(void) {
    u16 *state;
    u8 *bytes;
    int value;

    *((u16 *)&REG_DISPCNT) = 0;
    BgResetOffsets();
    state = (u16 *)&SysState;
    /* bits 6..13 of SysState+0x1F2 hold a screen mode (set to 14 here). */
    value = state[249] & ~0x3FC0;
    state[249] = value | (224 << 2);
    bytes = (u8 *)state;
    bytes[514] |= 2;
    StopMusic();
    ClearDayEvent();
    return 1;
}
