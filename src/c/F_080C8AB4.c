#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

s32 F_080C8AB4(void) {
    u8 *p0;
    FastClearMemory(&TimedDuelScreen, 56);
    F_080C8A2C();
    F_080C8A68();
    F_080C9B68();
    F_080C9590();
    F_080C89AC(136 << 1);
    TimedDuelScreen.unk_A_0 = 5;
    p0 = (u8 *)&SysState;
    p0[550] = 128 | p0[550];
    return 1;
}
