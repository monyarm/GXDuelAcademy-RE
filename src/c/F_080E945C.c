#include "global.h"
#include "structs/SysState.h"

#include "global.h"

s32 F_080E945C(void) {
    u16 *p0;
    int new_var;
    u8 *p1;
    *((u16 *)&REG_DISPCNT) = 0;
    BgResetOffsets();
    p0 = (u16 *)(&SysState);
    p0 = (u8 *)(&SysState);
    p0[249] = (new_var = 4294950975 & ((long long)p0[249])) | (224 << 2);
    p1 = p0;
    p1[514] = p1[514] | 2;
    StopMusic();
    F_080CD23C();
    return 1;
}
