// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

s32 F_080F0F6C(void) {
    s32 v0;
    u8 *p0;
    p0 = (u8 *)&SoundDriver;
    v0 = 0;
    if (p0[895] == p0[897]) v0 = 1;
    return v0;
}
